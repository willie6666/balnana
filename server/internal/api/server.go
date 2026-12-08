// Package api implements the HTTP API defined in api/openapi.yaml.
// api.gen.go is generated: run `go generate ./internal/api` after editing the spec.
package api

import (
	"context"
	"encoding/json"
	"log/slog"
	"net/http"
	"net/url"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/jackc/pgx/v5/pgxpool"

	"balnana/internal/config"
	"balnana/internal/mail"
	"balnana/internal/push"
	"balnana/internal/rates"
)

// Server implements StrictServerInterface.
type Server struct {
	settings      atomic.Pointer[settings]
	settingsMu    sync.Mutex // serializes reading, saving and applying runtime settings
	db            *pgxpool.Pool
	log           *slog.Logger
	version       string
	hub           *hub
	push          push.Sender // nil when the server sends no push notifications
	vapid         string      // the public key push messages are signed with
	pushing       sync.WaitGroup
	mailing       sync.WaitGroup
	creates       *buckets // groups created, by client
	invites       *buckets // invitations sent, by account
	signups       *buckets // password accounts made, by client
	emails        *buckets // address changes, by account
	guesses       *buckets // password guesses, by account
	devices       *buckets // push devices registered, by client
	claims        *buckets // transaction IDs tried, by account
	checkouts     *buckets // PayPal checkouts started, by account
	allGuesses    *buckets // wrong passwords, by account from anywhere
	resets        *buckets // password reset requests, by client
	resetMails    *buckets // password reset emails, by address and client
	allResetMails *buckets // password reset emails, by address
	rejected      *buckets // payment notifications logged as turned away, by provider
	rates         *rates.Cache
	rateSource    func(*config.Config) rates.Source
}

// settings are the configuration in force and what it sets up. An
// administrator can change them while the server runs (see admin.go), so
// handlers read them once per use through Server.conf and friends.
type settings struct {
	cfg   *config.Config
	mail  mail.Sender // nil when the server has no email
	oauth map[string]*oauthProvider
	play  *playClient // nil when the server sells nothing through Google Play
	// appStore is nil without the iOS app's bundle ID.
	appStore *appStoreClient
	// apple signs in from the iOS app; nil without its bundle ID or accounts.
	apple  *oauthProvider
	paypal *paypalClient // nil when the server takes no PayPal payments
}

var _ StrictServerInterface = (*Server)(nil)

func NewServer(cfg *config.Config, db *pgxpool.Pool, log *slog.Logger, version string) *Server {
	s := &Server{
		db:            db,
		log:           log,
		version:       version,
		hub:           newHub(),
		creates:       newBuckets(createPerMinute, time.Minute, createBurst),
		invites:       newBuckets(invitePerMinute, time.Minute, inviteBurst),
		signups:       newBuckets(signupPerHour, time.Hour, signupBurst),
		emails:        newBuckets(emailChangePerHour, time.Hour, emailChangeBurst),
		guesses:       newBuckets(guessPerHour, time.Hour, guessBurst),
		devices:       newBuckets(devicePerDay, day, deviceBurst),
		claims:        newBuckets(claimPerHour, time.Hour, claimBurst),
		checkouts:     newBuckets(checkoutPerHour, time.Hour, checkoutBurst),
		rejected:      newBuckets(1, time.Minute, 1),
		allGuesses:    newBuckets(allGuessPerHour, time.Hour, allGuessBurst),
		resets:        newBuckets(resetPerHour, time.Hour, resetBurst),
		resetMails:    newBuckets(resetMailPerDay, day, resetMailBurst),
		allResetMails: newBuckets(allResetMailPerDay, day, allResetMailBurst),
		rateSource:    rateSource,
	}
	s.rates = &rates.Cache{Store: rateStore{db}, Log: log}
	s.apply(cfg)
	return s
}

// apply puts cfg in force.
func (s *Server) apply(cfg *config.Config) {
	st := &settings{cfg: cfg, oauth: newOAuthProviders(cfg)}
	if cfg.SMTP.Enabled() {
		m, err := mail.NewSMTP(cfg.SMTP)
		if err != nil {
			s.log.Error("email is off", "err", err) // config.LoadWith checks the address first
		} else {
			st.mail = m
		}
	}
	st.play = newPlayClient(cfg, strings.TrimSuffix(cfg.PublicURL.String(), "/")+playPath)
	st.paypal = newPayPalClient(cfg)
	st.appStore = newAppStoreClient(cfg)
	st.apple = newAppleProvider(cfg)
	s.settings.Store(st)
}

// conf is the configuration in force.
func (s *Server) conf() *config.Config { return s.settings.Load().cfg }

// PublicURL is the server's address as people reach it, from the current
// settings, which an administrator can change while it runs.
func (s *Server) PublicURL() *url.URL { return s.conf().PublicURL }

// mailer sends email; nil when the server has none.
func (s *Server) mailer() mail.Sender { return s.settings.Load().mail }

func (s *Server) GetServerInfo(ctx context.Context, _ GetServerInfoRequestObject) (GetServerInfoResponseObject, error) {
	st := s.settings.Load()
	cfg := st.cfg
	accounts := cfg.AuthMode == config.AuthModeAccounts
	info := ServerInfo{
		Name:             "balnana",
		Version:          s.version,
		AuthMode:         ServerInfoAuthMode(cfg.AuthMode),
		Password:         accounts && cfg.Password,
		Signup:           ServerInfoSignup(cfg.Signup),
		Email:            st.mail != nil,
		EmailRequired:    cfg.RequireEmail,
		VerifiedRequired: accounts && cfg.RequireVerified,
		OauthProviders:   []OAuthProvider{},
		LinkGroups:       !accounts || cfg.LinkGroups,
		Push:             s.push != nil,
		ExchangeRates:    cfg.ExchangeRates,
		PublicUrl:        cfg.PublicURL.String(),
		SourceUrl:        cfg.SourceURL.String(),
	}
	if s.push != nil {
		info.VapidPublicKey = &s.vapid
	}
	if cfg.Billing {
		info.Billing = &ServerBilling{}
		if cfg.KofiURL != nil && cfg.KofiToken != "" {
			kofi := cfg.KofiURL.String()
			info.Billing.KofiUrl = &kofi
		}
		if st.paypal != nil {
			paypal := true
			info.Billing.Paypal = &paypal
		}
	}
	if cfg.PrivacyURL != nil {
		privacy := cfg.PrivacyURL.String()
		info.PrivacyUrl = &privacy
	}
	if cfg.TermsURL != nil {
		terms := cfg.TermsURL.String()
		info.TermsUrl = &terms
	}
	if cfg.MapStyle != "" {
		info.MapStyle = &cfg.MapStyle
	}
	if cfg.MapTiles != "" {
		info.MapTiles = &cfg.MapTiles
	}
	if cfg.MapStyle != "" || cfg.MapTiles != "" {
		info.MapAttribution = &cfg.MapAttribution
	}
	err := s.db.QueryRow(ctx, `select password_hash is null, setup_code is not null from admin`).
		Scan(&info.SetupRequired, &info.SetupCode)
	if err != nil {
		return nil, err
	}
	if info.Password && cfg.Signup != config.SignupOpen {
		// The first account may always sign up, so a closed server can start.
		err := s.db.QueryRow(ctx, `select not exists (select 1 from users)`).Scan(&info.FirstAccount)
		if err != nil {
			return nil, err
		}
	}
	if accounts {
		for _, p := range cfg.OAuthProviders() {
			info.OauthProviders = append(info.OauthProviders, OAuthProvider{Id: p.ID, Name: p.Name})
		}
		if st.apple != nil {
			apple := true
			info.AppleSignIn = &apple
		}
	}
	return GetServerInfo200JSONResponse(info), nil
}

// Healthz reports whether the server can reach its database.
func (s *Server) Healthz(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 2*time.Second)
	defer cancel()
	if err := s.db.Ping(ctx); err != nil {
		s.log.Warn("health check failed", "err", err)
		writeJSON(w, http.StatusServiceUnavailable, map[string]string{"status": "unavailable"})
		return
	}
	writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
}

// writeError sends an Error body. code is a stable machine code the app translates.
func writeError(w http.ResponseWriter, status int, code string) {
	writeJSON(w, status, Error{Code: code})
}

func writeJSON(w http.ResponseWriter, status int, body any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	_ = json.NewEncoder(w).Encode(body)
}

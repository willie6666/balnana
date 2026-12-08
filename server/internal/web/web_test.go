package web

import (
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"testing/fstest"
)

func TestSPAFallback(t *testing.T) {
	dir := t.TempDir()
	must(t, os.WriteFile(filepath.Join(dir, "index.html"), []byte("<html>app</html>"), 0o644))
	must(t, os.WriteFile(filepath.Join(dir, "main.dart.js"), []byte("js"), 0o644))
	must(t, os.WriteFile(filepath.Join(dir, ".secret"), []byte("x"), 0o644))
	h := Handler(dir, nil)

	cases := []struct {
		path   string
		status int
		body   string
	}{
		{"/", 200, "<html>app</html>"},
		{"/g/abc123", 200, "<html>app</html>"},
		{"/settings/server", 200, "<html>app</html>"},
		{"/main.dart.js", 200, "js"},
		{"/missing.js", 404, ""},
		{"/.secret", 404, ""},
	}
	for _, c := range cases {
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, c.path, nil))
		if rec.Code != c.status {
			t.Errorf("%s: status %d, want %d", c.path, rec.Code, c.status)
		}
		if c.body != "" && rec.Body.String() != c.body {
			t.Errorf("%s: body %q", c.path, rec.Body.String())
		}
	}
}

// Every page gets a preview in chat apps, which never names the group. Group
// links and invitations ask to join; view-only links say they are view only.
func TestPreview(t *testing.T) {
	dir := t.TempDir()
	must(t, os.WriteFile(filepath.Join(dir, "index.html"), []byte("<html><head><title>Balnana</title>\n  <meta name=\"description\" content=\"The app\">\n</head></html>"), 0o644))
	must(t, os.WriteFile(filepath.Join(dir, "preview.jpg"), []byte("jpg"), 0o644))
	public, _ := url.Parse("https://split.example.com/balnana")
	h := Handler(dir, func() *url.URL { return public })

	get := func(h http.Handler, path string) string {
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, path, nil))
		if rec.Code != http.StatusOK {
			t.Fatalf("%s: status %d", path, rec.Code)
		}
		return rec.Body.String()
	}
	titles := map[string]string{
		"/":                  "Balnana",
		"/index.html":        "Balnana",
		"/groups":            "Balnana",
		"/g/abc123":          "Join a group on Balnana",
		"/g/abc123/expenses": "Join a group on Balnana",
		"/invite/abc123":     "Join a group on Balnana",
		"/v/abc123":          "A Balnana group, view only",
		"/view":              "Balnana",
	}
	for path, title := range titles {
		body := get(h, path)
		if !strings.Contains(body, `<meta property="og:title" content="`+title+`">`) ||
			!strings.HasSuffix(body, "</head></html>") {
			t.Errorf("%s: %s", path, body)
		}
		// Its description takes the place of the app's.
		if strings.Contains(body, "The app") || strings.Count(body, `name="description"`) != 1 {
			t.Errorf("%s description: %s", path, body)
		}
		if !strings.Contains(body, `<meta property="og:image" content="https://split.example.com/balnana/preview.jpg">`) ||
			!strings.Contains(body, `content="summary_large_image"`) {
			t.Errorf("%s image: %s", path, body)
		}
	}

	// Without a picture in the build, or an address to give it, there is none.
	must(t, os.Remove(filepath.Join(dir, "preview.jpg")))
	for _, h := range []http.Handler{Handler(dir, func() *url.URL { return public }), Handler(dir, nil)} {
		if body := get(h, "/g/abc123"); strings.Contains(body, "og:image") || !strings.Contains(body, `content="summary"`) {
			t.Errorf("no picture: %s", body)
		}
	}

	// A page without a head is served as it is.
	must(t, os.WriteFile(filepath.Join(dir, "index.html"), []byte("<html>app</html>"), 0o644))
	if body := get(Handler(dir, nil), "/g/abc123"); body != "<html>app</html>" {
		t.Errorf("headless page: %s", body)
	}
}

func TestNoBuild(t *testing.T) {
	rec := httptest.NewRecorder()
	Handler(t.TempDir(), nil).ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/", nil))
	if rec.Code != http.StatusNotFound {
		t.Fatalf("status %d", rec.Code)
	}
}

func must(t *testing.T, err error) {
	t.Helper()
	if err != nil {
		t.Fatal(err)
	}
}

// Files without a modification time, as embedded ones are, carry an ETag, so
// a browser that has them is answered 304 instead of downloading them again.
func TestEmbeddedETag(t *testing.T) {
	h := serve(fstest.MapFS{
		"index.html":   {Data: []byte("<html>app</html>")},
		"main.dart.js": {Data: []byte("js")},
	}, true, nil)
	rec := httptest.NewRecorder()
	h.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/main.dart.js", nil))
	tag := rec.Header().Get("ETag")
	if rec.Code != 200 || tag == "" {
		t.Fatalf("status %d, etag %q", rec.Code, tag)
	}
	req := httptest.NewRequest(http.MethodGet, "/main.dart.js", nil)
	req.Header.Set("If-None-Match", tag)
	rec = httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusNotModified {
		t.Fatalf("revalidation: status %d", rec.Code)
	}
}

// Every file is named the same in every release, so each is revalidated:
// a new app or push worker reaches browsers that hold the old one.
func TestRevalidate(t *testing.T) {
	dir := t.TempDir()
	for _, name := range []string{"index.html", "push_sw.js", "push_strings.json", "main.dart.js"} {
		must(t, os.WriteFile(filepath.Join(dir, name), []byte("x"), 0o644))
	}
	h := Handler(dir, nil)
	for path, want := range map[string]string{"/push_sw.js": "no-cache", "/push_strings.json": "no-cache", "/main.dart.js": "no-cache"} {
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, path, nil))
		if got := rec.Header().Get("Cache-Control"); got != want {
			t.Errorf("%s: Cache-Control %q, want %q", path, got, want)
		}
	}
}

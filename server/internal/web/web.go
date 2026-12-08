// Package web serves the Flutter web build.
//
// The Docker build copies `app/build/web` into dist/ before compiling, so the
// binary carries the web app. In development, BALNANA_WEB_DIR serves a build
// from disk instead.
package web

import (
	"crypto/sha256"
	"embed"
	"encoding/hex"
	"html"
	"io/fs"
	"net/http"
	"net/url"
	"os"
	"path"
	"regexp"
	"strings"
	"sync"
)

//go:embed all:dist
var embedded embed.FS

// Handler serves static files and falls back to index.html for app routes
// such as /g/<token>, so deep links work on reload. publicURL gives the
// server's address as people reach it, which the link preview's image needs:
// chat apps don't follow a relative one. It is asked on each page, as an
// administrator can change it while the server runs.
func Handler(dir string, publicURL func() *url.URL) http.Handler {
	if dir != "" {
		return serve(os.DirFS(dir), false, publicURL)
	}
	files, _ := fs.Sub(embedded, "dist")
	return serve(files, true, publicURL)
}

// serve serves files. With tagged, which files without modification times
// (embedded ones) need, each carries an ETag of its content.
func serve(files fs.FS, tagged bool, publicURL func() *url.URL) http.Handler {
	var etags *sync.Map // name to ETag
	if tagged {
		etags = &sync.Map{}
	}
	index, err := fs.ReadFile(files, "index.html")
	if err != nil {
		return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
			http.Error(w, "The Balnana web app is not part of this build. The API is at /api/v1.", http.StatusNotFound)
		})
	}

	page := newPreviewPage(index, previewImage(files))
	link := func(p preview) []byte {
		var base *url.URL
		if publicURL != nil {
			base = publicURL()
		}
		return page.with(p, base)
	}

	fileServer := http.FileServerFS(files)
	compressed := &compressor{}
	serveIndex := func(w http.ResponseWriter, page []byte) {
		w.Header().Set("Content-Type", "text/html; charset=utf-8")
		w.Header().Set("Cache-Control", "no-cache")
		_, _ = w.Write(page)
	}

	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodGet && r.Method != http.MethodHead {
			http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
			return
		}
		name := strings.TrimPrefix(path.Clean(r.URL.Path), "/")
		if name == "" || name == "index.html" {
			serveIndex(w, link(appPreview))
			return
		}
		if strings.HasPrefix(name, ".") || strings.Contains(name, "/.") {
			http.NotFound(w, r)
			return
		}
		if info, err := fs.Stat(files, name); err == nil && !info.IsDir() {
			// No file of a Flutter build is named for its content, so a
			// browser or a proxy in front must ask again each time. Left
			// to guess, they go on running the last release's
			// main.dart.js under the new bootstrap.
			w.Header().Set("Cache-Control", "no-cache")
			// Embedded files carry no modification time, so without an ETag
			// browsers download the megabytes of the app again on every visit.
			var tag string
			if etags != nil {
				tag = etag(files, name, etags)
			}
			if compressed.serve(w, r, files, name, info, tag) {
				return
			}
			if tag != "" {
				w.Header().Set("ETag", tag)
			}
			fileServer.ServeHTTP(w, r)
			return
		}
		// Unknown paths with an extension are missing files, not app routes.
		if path.Ext(name) != "" {
			http.NotFound(w, r)
			return
		}
		switch {
		case strings.HasPrefix(name, "v/"):
			serveIndex(w, link(viewPreview))
		case strings.HasPrefix(name, "g/"), strings.HasPrefix(name, "invite/"):
			serveIndex(w, link(groupPreview))
		default:
			serveIndex(w, link(appPreview))
		}
	})
}

// preview is what chat apps show for a link to a page: its title and a line
// about it, in English, as a chat app fetching the page gives no language.
// None names a group, so people who only see the chat do not learn it.
type preview struct{ title, description string }

var (
	appPreview = preview{
		"Balnana",
		"Split group expenses with friends, and settle up with the fewest payments.",
	}
	// For group links and invitations: the person opening one was most
	// likely sent it to join.
	groupPreview = preview{
		"Join a group on Balnana",
		"See who paid what and who owes whom, and settle up with the fewest payments.",
	}
	viewPreview = preview{
		"A Balnana group, view only",
		"Who paid what and who owes whom. No account needed.",
	}
)

// previewImageName is the picture chat apps show with a link, 1200x630 as
// most of them want. A build without it gets previews without a picture.
const previewImageName = "preview.jpg"

func previewImage(files fs.FS) bool {
	info, err := fs.Stat(files, previewImageName)
	return err == nil && !info.IsDir()
}

// indexDescription is the app's own description in index, which the
// preview's takes the place of.
var indexDescription = regexp.MustCompile(`[ \t]*<meta name="description"[^>]*>\r?\n?`)

// previewPage is index cut where a preview's tags go, at the end of its head.
type previewPage struct {
	index      []byte
	head, tail string // empty when index has no head, and is served as it is
	image      bool
}

func newPreviewPage(index []byte, image bool) previewPage {
	page := string(index)
	if !strings.Contains(page, "</head>") {
		return previewPage{index: index}
	}
	page = indexDescription.ReplaceAllString(page, "")
	at := strings.Index(page, "</head>")
	return previewPage{index: index, head: page[:at], tail: page[at:], image: image}
}

// with is index with p's tags in its head. base is the server's public
// address; without it, or without the picture, the preview has none.
func (pg previewPage) with(p preview, base *url.URL) []byte {
	if pg.head == "" {
		return pg.index
	}
	var b strings.Builder
	b.WriteString(pg.head)
	b.WriteString(`  <meta property="og:site_name" content="Balnana">
  <meta property="og:type" content="website">
  <meta property="og:title" content="` + html.EscapeString(p.title) + `">
  <meta property="og:description" content="` + html.EscapeString(p.description) + `">
  <meta name="description" content="` + html.EscapeString(p.description) + `">
`)
	if pg.image && base != nil && base.Host != "" {
		image := strings.TrimSuffix(base.String(), "/") + "/" + previewImageName
		b.WriteString(`  <meta property="og:image" content="` + html.EscapeString(image) + `">
  <meta property="og:image:width" content="1200">
  <meta property="og:image:height" content="630">
  <meta property="og:image:alt" content="Balnana: split it, settle it.">
  <meta name="twitter:card" content="summary_large_image">
`)
	} else {
		b.WriteString(`  <meta name="twitter:card" content="summary">
`)
	}
	b.WriteString(pg.tail)
	return []byte(b.String())
}

// etag is the ETag of the embedded file name: a hash of its content, worked
// out once.
func etag(files fs.FS, name string, cache *sync.Map) string {
	if tag, ok := cache.Load(name); ok {
		return tag.(string)
	}
	data, err := fs.ReadFile(files, name)
	if err != nil {
		return ""
	}
	sum := sha256.Sum256(data)
	tag := `"` + hex.EncodeToString(sum[:16]) + `"`
	cache.Store(name, tag)
	return tag
}

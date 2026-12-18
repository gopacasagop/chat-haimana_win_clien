package main

import (
	"net/url"
	"strings"

	webview "github.com/webview/webview_go"
)

const (
	primaryURL = "http://haimanaradio.go.ro:3080/"
	backupURL  = "http://haimanaradio.home.ro:3080/"
)

func normalizeURL(raw string) string {
	s := strings.TrimSpace(raw)
	if s == "" {
		return primaryURL
	}
	if !strings.HasPrefix(s, "http://") && !strings.HasPrefix(s, "https://") {
		s = "http://" + s
	}
	parsed, err := url.Parse(s)
	if err != nil || parsed.Host == "" {
		return primaryURL
	}
	return parsed.String()
}

func main() {
	targetURL := normalizeURL(primaryURL)

	w := webview.New(false)
	defer w.Destroy()

	w.SetTitle("Haimana Radio Chat")
	w.SetSize(1280, 820, webview.HintNone)

	// Incarca direct URL-ul serverului; daca nu raspunde, incearca backup-ul
	w.Init(`
		window.__HAIMANA_BACKUP_URL__ = ` + "`" + backupURL + "`" + `;
		window.addEventListener('error', function(ev) {
			if (ev && ev.target && ev.target.tagName === 'IFRAME') return;
		}, true);
	`)
	w.Navigate(targetURL)
	w.Run()
}

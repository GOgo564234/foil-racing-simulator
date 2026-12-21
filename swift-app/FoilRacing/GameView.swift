// Die Web-Ansicht, in der das Spiel läuft – für Mac (AppKit) und iPhone/iPad (UIKit).
// Sicherheit: Es wird nur die mitgelieferte index.html geladen. Links ins Internet öffnen im normalen Browser.

import SwiftUI
import WebKit

/// Web-Ansicht für das Spiel. Auf dem Mac nimmt sie sofort die Tastatur an (A/D lenken, Leertaste pumpen …).
final class GameWebView: WKWebView {
    #if os(macOS)
    override var acceptsFirstResponder: Bool { true }

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        window?.makeFirstResponder(self)
    }
    #endif
}

/// Baut die Web-Ansicht, lädt das Spiel und entscheidet, welche Seiten geöffnet werden dürfen.
@MainActor
final class GameCoordinator: NSObject, WKNavigationDelegate, WKUIDelegate {

    func makeWebView() -> WKWebView {
        let config = WKWebViewConfiguration()
        config.mediaTypesRequiringUserActionForPlayback = []      // Töne (Startsignal, Warnungen) sofort erlaubt
        #if os(iOS)
        config.allowsInlineMediaPlayback = true
        #endif

        let webView = GameWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.allowsBackForwardNavigationGestures = false

        #if os(iOS)
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 0.02, green: 0.13, blue: 0.17, alpha: 1)
        webView.scrollView.isScrollEnabled = false             // Spiel steht still, kein Wackeln beim Wischen
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.pinchGestureRecognizer?.isEnabled = false   // kein Zoomen mit zwei Fingern
        #else
        webView.underPageBackgroundColor = NSColor(red: 0.02, green: 0.13, blue: 0.17, alpha: 1)
        #endif

        if let page = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        } else {
            webView.loadHTMLString(Self.missingGamePage, baseURL: nil)
        }
        return webView
    }

    // Nur die eigenen Dateien im App-Paket öffnen; https-Links gehen in den normalen Browser.
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction) async -> WKNavigationActionPolicy {
        guard let url = navigationAction.request.url else { return .cancel }
        if url.isFileURL || url.scheme == "about" { return .allow }
        if url.scheme == "https" { openInBrowser(url) }
        return .cancel
    }

    // Links mit target="_blank": ebenfalls im Browser öffnen, kein zweites Fenster in der App.
    func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration,
                 for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let url = navigationAction.request.url, url.scheme == "https" { openInBrowser(url) }
        return nil
    }

    private func openInBrowser(_ url: URL) {
        #if os(macOS)
        NSWorkspace.shared.open(url)
        #else
        UIApplication.shared.open(url)
        #endif
    }

    /// Hinweis, falls index.html beim Bauen nicht ins App-Paket kam.
    static let missingGamePage = """
    <html><body style="background:#06202b;color:#fff;font:18px -apple-system,sans-serif;padding:40px">
    <h2>Spieldatei fehlt</h2>
    <p>Die Dateien <b>index.html</b> und <b>three.min.js</b> müssen im Ordner <b>FoilRacing</b> des Xcode-Projekts liegen.</p>
    </body></html>
    """
}

#if os(macOS)
struct GameView: NSViewRepresentable {
    func makeCoordinator() -> GameCoordinator { GameCoordinator() }
    func makeNSView(context: Context) -> WKWebView { context.coordinator.makeWebView() }
    func updateNSView(_ nsView: WKWebView, context: Context) {}
}
#else
struct GameView: UIViewRepresentable {
    func makeCoordinator() -> GameCoordinator { GameCoordinator() }
    func makeUIView(context: Context) -> WKWebView { context.coordinator.makeWebView() }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
#endif

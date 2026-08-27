import SwiftUI
import WebKit

struct ContentView: View {
    var body: some View {
        VodafoneWebView()
            .ignoresSafeArea()
    }
}

struct VodafoneWebView: UIViewRepresentable {

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.defaultWebpagePreferences.allowsContentJavaScript = true
        config.websiteDataStore = .default()

        let webView = WKWebView(frame: .zero, configuration: config)

        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator

        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.backgroundColor = .black

        var htmlURL: URL?

        // Önce Resources klasöründe ara
        htmlURL = Bundle.main.url(
            forResource: "index",
            withExtension: "html",
            subdirectory: "Resources"
        )

        // Bulamazsa uygulamanın ana bundle'ında ara
        if htmlURL == nil {
            htmlURL = Bundle.main.url(
                forResource: "index",
                withExtension: "html"
            )
        }

        if let url = htmlURL {

            let accessURL = Bundle.main.bundleURL

            webView.loadFileURL(
                url,
                allowingReadAccessTo: accessURL
            )

        } else {

            let errorHTML = """
            <html>
            <body style="
                background:#111;
                color:white;
                font-family:-apple-system;
                display:flex;
                align-items:center;
                justify-content:center;
                height:100vh;
                text-align:center;
            ">
                <div>
                    <h2>Vodafone Uzman</h2>
                    <p>index.html bulunamadı.</p>
                </div>
            </body>
            </html>
            """

            webView.loadHTMLString(errorHTML, baseURL: nil)
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
        ) {

            guard let url = navigationAction.request.url else {
                decisionHandler(.allow)
                return
            }

            let scheme = url.scheme?.lowercased() ?? ""

            if ["file", "about", "data", "blob"].contains(scheme) {
                decisionHandler(.allow)
                return
            }

            UIApplication.shared.open(url)
            decisionHandler(.cancel)
        }

        func webView(
            _ webView: WKWebView,
            didFail navigation: WKNavigation!,
            withError error: Error
        ) {
            print("WebView error:", error.localizedDescription)
        }

        func webView(
            _ webView: WKWebView,
            didFailProvisionalNavigation navigation: WKNavigation!,
            withError error: Error
        ) {
            print("WebView provisional error:", error.localizedDescription)
        }
    }
}

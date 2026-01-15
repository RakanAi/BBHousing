
import SwiftUI
internal import WebKit
import Combine
struct WebView: UIViewRepresentable {
    @ObservedObject var model: WebViewModel
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        model.load(url)
        return model.webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        // No updates needed; we reuse the same WKWebView instance
    }
}

import SwiftUI
import Combine
internal import WebKit

struct ContentView: View {
    @StateObject private var web = WebViewModel()
    private let startURL = URL(string: "https://baibarsbrothers.com")! // change to your site

    var body: some View {
        VStack(spacing: 0) {
            if web.isLoading || web.progress < 1 {
                ProgressView(value: web.progress)
                    .progressViewStyle(.linear)
            }

            WebView(model: web, url: startURL)

            HStack {
                Button { web.webView.goBack() } label: {
                    Image(systemName: "chevron.backward")
                }.disabled(!web.canGoBack)

                Button { web.webView.goForward() } label: {
                    Image(systemName: "chevron.forward")
                }.disabled(!web.canGoForward)

                Spacer()

                Button { web.webView.reload() } label: {
                    Image(systemName: "arrow.clockwise")
                }
            }
            .padding(.horizontal)
            .frame(height: 0)
            .background(.ultraThinMaterial)
        }
        .ignoresSafeArea(.keyboard)
    }
    
    
}

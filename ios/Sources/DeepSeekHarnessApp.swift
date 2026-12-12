import SwiftUI

@main
struct DeepSeekHarnessApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @AppStorage("backendURL") private var backendURL = ""
    @State private var activeURL: URL?
    @State private var loadError: String?

    private var configuredURL: URL? {
        let candidate = backendURL.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: candidate),
              url.scheme == "https",
              url.host != nil else { return nil }
        return url
    }

    var body: some View {
        NavigationStack {
            Group {
                if let activeURL {
                    HarnessWebView(url: activeURL, loadError: $loadError)
                        .ignoresSafeArea(edges: .bottom)
                } else {
                    setupView
                }
            }
            .navigationTitle("DeepSeekHarness")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if activeURL != nil {
                        Button {
                            NotificationCenter.default.post(name: .reloadHarnessWebView, object: nil)
                        } label: {
                            Image(systemName: "arrow.clockwise")
                        }
                        .accessibilityLabel("Tải lại")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    if activeURL != nil {
                        Button("Máy chủ") { activeURL = nil }
                    }
                }
            }
        }
        .onAppear {
            if let url = configuredURL { activeURL = url }
        }
        .onChange(of: backendURL) { _ in
            loadError = nil
        }
    }

    private var setupView: some View {
        Form {
            Section("Kết nối máy chủ Render") {
                TextField("https://ten-dich-vu.onrender.com", text: $backendURL)
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                Button("Kết nối") {
                    guard let url = configuredURL else {
                        loadError = "Nhập URL HTTPS hợp lệ của máy chủ Render."
                        return
                    }
                    loadError = nil
                    activeURL = url
                }
                .disabled(configuredURL == nil)
            }
            Section {
                Text("Ứng dụng này là WebView client. DeepSeek Harness và tiến trình AI chạy trên máy chủ, không chạy trực tiếp trên iPhone.")
                Text("Bản backend hiện tại chưa có bước bootstrap an toàn cho launch URL có xác thực. Nếu trang yêu cầu token hoặc không tải được, cần hoàn thiện phần đăng nhập/khởi tạo máy chủ trước khi sử dụng.")
                    .foregroundStyle(.secondary)
            }
            if let loadError {
                Section("Thông báo") {
                    Text(loadError).foregroundStyle(.red)
                }
            }
        }
    }
}

extension Notification.Name {
    static let reloadHarnessWebView = Notification.Name("reloadHarnessWebView")
}

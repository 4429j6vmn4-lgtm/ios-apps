import SwiftUI

struct ContentView: View {
    @State private var host = "1.1.1.1"
    @State private var latency: String = "—"
    @State private var isPinging = false
    @State private var history: [String] = []
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    
    var body: some View {
        NavigationStack {
            ZStack {
                charcoal.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text("Network Ping")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(ivory)
                    
                    TextField("Host or IP", text: $host)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    
                    Button {
                        Task { await ping() }
                    } label: {
                        HStack {
                            if isPinging {
                                ProgressView()
                                    .tint(charcoal)
                            }
                            Text(isPinging ? "Pinging…" : "Ping")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(amber)
                        .foregroundStyle(charcoal)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(isPinging || host.isEmpty)
                    .padding(.horizontal)
                    
                    Text(latency)
                        .font(.system(size: 42, weight: .medium, design: .monospaced))
                        .foregroundStyle(amber)
                    
                    if !history.isEmpty {
                        List(history, id: \.self) { item in
                            Text(item)
                                .font(.system(.body, design: .monospaced))
                                .listRowBackground(Color.white.opacity(0.05))
                                .foregroundStyle(ivory)
                        }
                        .scrollContentBackground(.hidden)
                    }
                    
                    Spacer()
                }
                .padding(.top, 40)
            }
            .navigationBarHidden(true)
        }
    }
    
    private func ping() async {
        isPinging = true
        latency = "…"
        let start = Date()
        
        guard let url = URL(string: host.hasPrefix("http") ? host : "https://\(host)") else {
            latency = "Invalid host"
            isPinging = false
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "HEAD"
        request.timeoutInterval = 5
        
        do {
            let (_, response) = try await URLSession.shared.data(for: request)
            let ms = Int(Date().timeIntervalSince(start) * 1000)
            if let http = response as? HTTPURLResponse {
                latency = "\(ms) ms  (\(http.statusCode))"
                history.insert("\(host) → \(ms) ms", at: 0)
            } else {
                latency = "\(ms) ms"
                history.insert("\(host) → \(ms) ms", at: 0)
            }
        } catch {
            latency = "Timeout / Error"
            history.insert("\(host) → fail", at: 0)
        }
        
        if history.count > 12 { history = Array(history.prefix(12)) }
        isPinging = false
    }
}

#Preview {
    ContentView()
}

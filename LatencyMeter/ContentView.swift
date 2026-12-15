import SwiftUI

struct ContentView: View {
    @State private var samples: [Int] = []
    @State private var isRunning = false
    @State private var current = 0
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    private let liveRed = Color(red: 0.886, green: 0.294, blue: 0.294)
    
    var body: some View {
        ZStack {
            charcoal.ignoresSafeArea()
            
            VStack(spacing: 24) {
                Text("Latency Meter")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundStyle(ivory)
                    .padding(.top, 40)
                
                Text("\(current) ms")
                    .font(.system(size: 52, weight: .medium, design: .monospaced))
                    .foregroundStyle(colorFor(current))
                
                HStack(alignment: .bottom, spacing: 4) {
                    ForEach(Array(samples.enumerated()), id: \.offset) { _, value in
                        RoundedRectangle(cornerRadius: 3)
                            .fill(colorFor(value))
                            .frame(width: 10, height: CGFloat(max(4, min(value / 2, 120))))
                    }
                }
                .frame(height: 130)
                .padding(.horizontal)
                
                Button {
                    if isRunning {
                        isRunning = false
                    } else {
                        isRunning = true
                        Task { await runLoop() }
                    }
                } label: {
                    Text(isRunning ? "Stop" : "Start")
                        .fontWeight(.semibold)
                        .frame(width: 140, height: 48)
                        .background(isRunning ? liveRed : amber)
                        .foregroundStyle(charcoal)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                
                Spacer()
            }
        }
    }
    
    private func colorFor(_ ms: Int) -> Color {
        if ms < 50 { return amber }
        if ms < 120 { return ivory }
        return liveRed
    }
    
    private func runLoop() async {
        while isRunning {
            let start = Date()
            do {
                let url = URL(string: "https://1.1.1.1")!
                var request = URLRequest(url: url)
                request.httpMethod = "HEAD"
                request.timeoutInterval = 3
                _ = try await URLSession.shared.data(for: request)
                let ms = Int(Date().timeIntervalSince(start) * 1000)
                await MainActor.run {
                    current = ms
                    samples.append(ms)
                    if samples.count > 24 { samples.removeFirst() }
                }
            } catch {
                await MainActor.run {
                    current = 999
                    samples.append(999)
                    if samples.count > 24 { samples.removeFirst() }
                }
            }
            try? await Task.sleep(nanoseconds: 800_000_000)
        }
    }
}

#Preview {
    ContentView()
}

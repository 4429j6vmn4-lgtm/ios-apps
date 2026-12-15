import SwiftUI

struct ContentView: View {
    @State private var totalMinutes: Double = 60
    @State private var remaining: TimeInterval = 3600
    @State private var isRunning = false
    @State private var timer: Timer?
    @State private var markers: [String] = []
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    private let liveRed = Color(red: 0.886, green: 0.294, blue: 0.294)
    
    var body: some View {
        ZStack {
            charcoal.ignoresSafeArea()
            
            VStack(spacing: 28) {
                Text("DJ Set Timer")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundStyle(ivory)
                
                Text(timeString(from: remaining))
                    .font(.system(size: 56, weight: .medium, design: .monospaced))
                    .foregroundStyle(remaining < 300 ? liveRed : amber)
                
                Slider(value: $totalMinutes, in: 15...180, step: 5)
                    .tint(amber)
                    .padding(.horizontal)
                    .disabled(isRunning)
                    .onChange(of: totalMinutes) { _, new in
                        if !isRunning {
                            remaining = new * 60
                        }
                    }
                
                Text("\(Int(totalMinutes)) min set")
                    .foregroundStyle(ivory.opacity(0.7))
                
                HStack(spacing: 20) {
                    Button {
                        if isRunning {
                            stop()
                        } else {
                            start()
                        }
                    } label: {
                        Text(isRunning ? "Pause" : "Start")
                            .fontWeight(.semibold)
                            .frame(width: 120, height: 48)
                            .background(isRunning ? liveRed : amber)
                            .foregroundStyle(charcoal)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    Button {
                        mark()
                    } label: {
                        Text("Mark")
                            .fontWeight(.semibold)
                            .frame(width: 120, height: 48)
                            .background(ivory.opacity(0.15))
                            .foregroundStyle(ivory)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(!isRunning)
                }
                
                if !markers.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Markers")
                            .font(.headline)
                            .foregroundStyle(ivory)
                        ForEach(markers, id: \.self) { m in
                            Text(m)
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(amber)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.top, 50)
        }
    }
    
    private func timeString(from interval: TimeInterval) -> String {
        let m = Int(interval) / 60
        let s = Int(interval) % 60
        return String(format: "%02d:%02d", m, s)
    }
    
    private func start() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if remaining > 0 {
                remaining -= 1
            } else {
                stop()
            }
        }
    }
    
    private func stop() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }
    
    private func mark() {
        let elapsed = totalMinutes * 60 - remaining
        markers.insert(timeString(from: elapsed), at: 0)
    }
}

#Preview {
    ContentView()
}

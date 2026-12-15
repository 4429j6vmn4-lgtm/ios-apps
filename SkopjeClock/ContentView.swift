import SwiftUI

struct CityClock: Identifiable {
    let id = UUID()
    let name: String
    let timeZone: String
}

struct ContentView: View {
    private let cities: [CityClock] = [
        CityClock(name: "Skopje", timeZone: "Europe/Skopje"),
        CityClock(name: "Berlin", timeZone: "Europe/Berlin"),
        CityClock(name: "London", timeZone: "Europe/London"),
        CityClock(name: "New York", timeZone: "America/New_York"),
        CityClock(name: "Tokyo", timeZone: "Asia/Tokyo")
    ]
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    
    @State private var now = Date()
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            charcoal.ignoresSafeArea()
            
            VStack(spacing: 24) {
                Text("Skopje Clock")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(ivory)
                    .padding(.top, 40)
                
                ForEach(cities) { city in
                    HStack {
                        Text(city.name)
                            .font(.title3.weight(.medium))
                            .foregroundStyle(ivory)
                        
                        Spacer()
                        
                        Text(timeString(for: city.timeZone))
                            .font(.system(.title2, design: .monospaced))
                            .foregroundStyle(city.name == "Skopje" ? amber : ivory.opacity(0.85))
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 8)
                }
                
                Spacer()
            }
        }
        .onReceive(timer) { now = $0 }
    }
    
    private func timeString(for tzIdentifier: String) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = TimeZone(identifier: tzIdentifier)
        formatter.dateFormat = "HH:mm:ss"
        return formatter.string(from: now)
    }
}

#Preview {
    ContentView()
}

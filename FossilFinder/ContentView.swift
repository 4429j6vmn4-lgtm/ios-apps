import SwiftUI

struct ContentView: View {
    @State private var digs = 0
    @State private var found: [String] = []
    @State private var message = "Tap Dig to search"
    
    private let fossils = ["🦷 Tooth", "🦴 Bone", "🦕 Dino", "🪨 Rock", "💎 Crystal", "🌿 Leaf", "🐚 Shell"]
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    private let canvas = Color(red: 0.545, green: 0.420, blue: 0.243)
    
    var body: some View {
        ZStack {
            charcoal.ignoresSafeArea()
            
            VStack(spacing: 28) {
                Text("Fossil Finder")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(ivory)
                    .padding(.top, 40)
                
                Text(message)
                    .font(.title3)
                    .foregroundStyle(amber)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Button {
                    dig()
                } label: {
                    Text("Dig")
                        .font(.title2.weight(.bold))
                        .frame(width: 140, height: 140)
                        .background(canvas)
                        .foregroundStyle(ivory)
                        .clipShape(Circle())
                        .shadow(color: amber.opacity(0.4), radius: 12)
                }
                
                Text("Digs: \(digs)")
                    .foregroundStyle(ivory.opacity(0.7))
                
                if !found.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Collection")
                            .font(.headline)
                            .foregroundStyle(ivory)
                        ForEach(found, id: \.self) { f in
                            Text(f)
                                .foregroundStyle(amber)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 32)
                }
                
                Spacer()
            }
        }
    }
    
    private func dig() {
        digs += 1
        if Bool.random() && Bool.random() {
            let item = fossils.randomElement()!
            found.append(item)
            message = "You found \(item)!"
        } else {
            message = ["Nothing here…", "Just dirt", "Keep digging", "Almost…"].randomElement()!
        }
    }
}

#Preview {
    ContentView()
}

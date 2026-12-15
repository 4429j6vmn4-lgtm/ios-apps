import SwiftUI

struct MixLink: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let url: URL
    let systemImage: String
}

struct ContentView: View {
    private let links: [MixLink] = [
        MixLink(title: "YouTube", subtitle: "@DinoRingovAI", url: URL(string: "https://youtube.com/@DinoRingovAI")!, systemImage: "play.rectangle.fill"),
        MixLink(title: "Mixcloud", subtitle: "Full sets", url: URL(string: "https://www.mixcloud.com/")!, systemImage: "headphones"),
        MixLink(title: "SoundCloud", subtitle: "Tracks & mixes", url: URL(string: "https://soundcloud.com/")!, systemImage: "waveform"),
        MixLink(title: "ringovinc.com", subtitle: "Home", url: URL(string: "https://ringovinc.com")!, systemImage: "globe")
    ]
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    
    var body: some View {
        ZStack {
            charcoal.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Mix Launcher")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(ivory)
                    .padding(.top, 40)
                
                Text("Dino Ringov · Skopje")
                    .foregroundStyle(ivory.opacity(0.6))
                
                ForEach(links) { link in
                    Link(destination: link.url) {
                        HStack(spacing: 16) {
                            Image(systemName: link.systemImage)
                                .font(.title2)
                                .foregroundStyle(amber)
                                .frame(width: 36)
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(link.title)
                                    .font(.headline)
                                    .foregroundStyle(ivory)
                                Text(link.subtitle)
                                    .font(.subheadline)
                                    .foregroundStyle(ivory.opacity(0.6))
                            }
                            
                            Spacer()
                            
                            Image(systemName: "arrow.up.right")
                                .foregroundStyle(amber.opacity(0.7))
                        }
                        .padding()
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}

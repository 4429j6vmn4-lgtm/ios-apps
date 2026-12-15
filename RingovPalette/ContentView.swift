import SwiftUI
import UniformTypeIdentifiers

struct BrandColor: Identifiable {
    let id = UUID()
    let name: String
    let hex: String
    let color: Color
}

struct ContentView: View {
    private let colors: [BrandColor] = [
        BrandColor(name: "Charcoal", hex: "#101114", color: Color(red: 0.063, green: 0.067, blue: 0.078)),
        BrandColor(name: "Ivory", hex: "#f4efe6", color: Color(red: 0.957, green: 0.937, blue: 0.902)),
        BrandColor(name: "Amber", hex: "#e8a04a", color: Color(red: 0.910, green: 0.627, blue: 0.290)),
        BrandColor(name: "Live Red", hex: "#e24b4b", color: Color(red: 0.886, green: 0.294, blue: 0.294))
    ]
    
    @State private var copied: String?
    
    var body: some View {
        ZStack {
            Color(red: 0.063, green: 0.067, blue: 0.078).ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Ringov Palette")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.957, green: 0.937, blue: 0.902))
                    .padding(.top, 40)
                
                Text("ringovinc.com brand colors")
                    .foregroundStyle(.white.opacity(0.6))
                
                ForEach(colors) { c in
                    HStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(c.color)
                            .frame(width: 64, height: 64)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(c.name)
                                .font(.headline)
                                .foregroundStyle(Color(red: 0.957, green: 0.937, blue: 0.902))
                            Text(c.hex)
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(Color(red: 0.910, green: 0.627, blue: 0.290))
                        }
                        
                        Spacer()
                        
                        Button {
                            UIPasteboard.general.string = c.hex
                            copied = c.hex
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                copied = nil
                            }
                        } label: {
                            Image(systemName: copied == c.hex ? "checkmark" : "doc.on.doc")
                                .foregroundStyle(Color(red: 0.910, green: 0.627, blue: 0.290))
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.05))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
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

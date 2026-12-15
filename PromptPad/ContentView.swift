import SwiftUI

struct ContentView: View {
    @State private var text = ""
    @AppStorage("savedPrompt") private var saved = ""
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    
    var body: some View {
        NavigationStack {
            ZStack {
                charcoal.ignoresSafeArea()
                
                VStack(spacing: 16) {
                    TextEditor(text: $text)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(ivory)
                        .padding()
                    
                    HStack(spacing: 16) {
                        Button("Save") {
                            saved = text
                        }
                        .buttonStyle(PadButton(amber: amber, charcoal: charcoal))
                        
                        Button("Load") {
                            text = saved
                        }
                        .buttonStyle(PadButton(amber: amber, charcoal: charcoal))
                        
                        Button("Clear") {
                            text = ""
                        }
                        .buttonStyle(PadButton(amber: amber, charcoal: charcoal))
                    }
                    .padding(.bottom, 20)
                }
            }
            .navigationTitle("Prompt Pad")
            .toolbarColorScheme(.dark, for: .navigationBar)
            .onAppear {
                if text.isEmpty && !saved.isEmpty {
                    text = saved
                }
            }
        }
    }
}

struct PadButton: ButtonStyle {
    let amber: Color
    let charcoal: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .fontWeight(.semibold)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(amber.opacity(configuration.isPressed ? 0.7 : 1))
            .foregroundStyle(charcoal)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    ContentView()
}

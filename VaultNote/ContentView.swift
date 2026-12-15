import SwiftUI

struct ContentView: View {
    @AppStorage("vaultNote") private var note = ""
    @AppStorage("vaultLocked") private var isLocked = false
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    
    var body: some View {
        NavigationStack {
            ZStack {
                charcoal.ignoresSafeArea()
                
                if isLocked {
                    VStack(spacing: 24) {
                        Image(systemName: "lock.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(amber)
                        
                        Text("Vault Locked")
                            .font(.title2.weight(.semibold))
                            .foregroundStyle(ivory)
                        
                        Button("Unlock") {
                            isLocked = false
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(amber)
                    }
                } else {
                    VStack {
                        TextEditor(text: $note)
                            .scrollContentBackground(.hidden)
                            .padding(12)
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .foregroundStyle(ivory)
                            .padding()
                        
                        Button("Lock Vault") {
                            isLocked = true
                        }
                        .fontWeight(.semibold)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(amber)
                        .foregroundStyle(charcoal)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationTitle("Vault Note")
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}

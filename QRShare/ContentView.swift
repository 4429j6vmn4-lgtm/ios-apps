import SwiftUI
import CoreImage.CIFilterBuiltins

struct ContentView: View {
    @State private var text = "https://ringovinc.com"
    
    private let charcoal = Color(red: 0.063, green: 0.067, blue: 0.078)
    private let ivory = Color(red: 0.957, green: 0.937, blue: 0.902)
    private let amber = Color(red: 0.910, green: 0.627, blue: 0.290)
    
    var body: some View {
        ZStack {
            charcoal.ignoresSafeArea()
            
            VStack(spacing: 28) {
                Text("QR Share")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(ivory)
                    .padding(.top, 40)
                
                TextField("URL or text", text: $text)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                
                if let image = generateQR(from: text) {
                    Image(uiImage: image)
                        .interpolation(.none)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 240, height: 240)
                        .padding()
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                
                Text("ringovinc.com")
                    .foregroundStyle(amber)
                
                Spacer()
            }
        }
    }
    
    private func generateQR(from string: String) -> UIImage? {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(string.utf8)
        filter.correctionLevel = "M"
        
        guard let output = filter.outputImage else { return nil }
        
        let scaled = output.transformed(by: CGAffineTransform(scaleX: 10, y: 10))
        guard let cg = context.createCGImage(scaled, from: scaled.extent) else { return nil }
        return UIImage(cgImage: cg)
    }
}

#Preview {
    ContentView()
}

import SwiftUI

struct ContentView: View {
    @State private var taps = 0
    @State private var hue: Double = 0.55

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(hue: hue, saturation: 0.7, brightness: 0.95),
                    Color(hue: (hue + 0.15).truncatingRemainder(dividingBy: 1), saturation: 0.8, brightness: 0.6)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Hello, Appetize")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text("Taps: \(taps)")
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))

                Button {
                    taps += 1
                    withAnimation(.easeInOut(duration: 0.4)) {
                        hue = Double.random(in: 0...1)
                    }
                } label: {
                    Text("Tap me")
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(.black)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 14)
                        .background(Color.white)
                        .clipShape(Capsule())
                        .shadow(radius: 6, y: 3)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}

import SwiftUI

struct EffectsSection: View {
    @State private var showAlert = false
    @State private var rotation = 0.0

    var body: some View {
        VStack(spacing: 20) {
            Button("Show Alert") { showAlert = true }
            Rectangle()
                .fill(.ultraThinMaterial)
                .frame(width: 100, height: 100)
                .rotationEffect(.degrees(rotation))
                .animation(.easeInOut(duration: 1), value: rotation)
                .onTapGesture { rotation += 45 }
        }
        .alert("Nice!", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        }
        .padding()
    }
}

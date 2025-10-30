import SwiftUI

struct DisplaySection: View {
    var body: some View {
        VStack(spacing: 15) {
            Image(systemName: "sparkles")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .symbolRenderingMode(.palette)
                .foregroundStyle(.white, .blue)
            Text("Hello SwiftUI!")
                .font(.title)
                .bold()
            ProgressView()
        }
        .padding()
    }
}

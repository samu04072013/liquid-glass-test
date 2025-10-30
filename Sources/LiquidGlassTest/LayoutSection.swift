import SwiftUI

struct LayoutSection: View {
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Left")
                Spacer()
                Text("Right")
            }
            Divider()
            LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 3)) {
                ForEach(1...9, id: \.self) { n in
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.thinMaterial)
                        .frame(height: 60)
                        .overlay(Text("\(n)"))
                }
            }
        }
        .padding()
    }
}

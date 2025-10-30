import SwiftUI

struct ControlsSection: View {
    @State private var isOn = false
    @State private var value = 0.5

    var body: some View {
        VStack(spacing: 15) {
            Button("Press Me") {}
                .buttonStyle(.borderedProminent)

            Toggle("Enable option", isOn: $isOn)
                .tint(.blue)

            Slider(value: $value)
            ProgressView(value: value)
        }
        .padding()
    }
}

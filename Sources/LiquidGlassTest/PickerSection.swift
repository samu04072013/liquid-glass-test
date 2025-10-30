import SwiftUI

struct PickerSection: View {
    @State private var choice = "Apple"
    let fruits = ["Apple", "Banana", "Cherry"]

    var body: some View {
        VStack(spacing: 15) {
            Picker("Fruit", selection: $choice) {
                ForEach(fruits, id: \.self) { Text($0) }
            }
            .pickerStyle(.segmented)

            Menu("Options") {
                Button("Option 1") {}
                Button("Option 2") {}
            }
        }
        .padding()
    }
}

import SwiftUI

struct InputSection: View {
    @State private var text = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 15) {
            TextField("Enter text", text: $text)
                .textFieldStyle(.roundedBorder)
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
            TextEditor(text: .constant("Multiline text"))
                .frame(height: 80)
                .scrollContentBackground(.hidden)
        }
        .padding()
    }
}

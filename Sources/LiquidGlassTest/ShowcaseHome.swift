import SwiftUI

struct ShowcaseHome: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 30) {
                    SectionHeader("Controls")
                    ControlsSection()
                    
                    SectionHeader("Input & Forms")
                    InputSection()
                    
                    SectionHeader("Display & Images")
                    DisplaySection()
                    
                    SectionHeader("Pickers & Menus")
                    PickerSection()
                    
                    SectionHeader("Containers & Layouts")
                    LayoutSection()
                    
                    SectionHeader("Effects & Animations")
                    EffectsSection()
                }
                .padding(30)
            }
            .background(
                ZStack {
                    // Dynamic liquid glass background
                    LinearGradient(
                        gradient: Gradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .blur(radius: 60)
                    .ignoresSafeArea()
                    
                    Rectangle()
                        .fill(.ultraThinMaterial)
                        .ignoresSafeArea()
                }
            )
            .navigationTitle("🫧 Liquid Glass Showcase")
        }
    }
}

// Helper for section titles
struct SectionHeader: View {
    var title: String
    init(_ title: String) { self.title = title }
    var body: some View {
        Text(title)
            .font(.title2.bold())
            .padding(.top, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

import SwiftUI

@main
struct PortfolioApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

/// Bio header only, same text as `watchos/Models/PortfolioData.swift`.
struct ContentView: View {
    var body: some View {
        VStack(spacing: 8) {
            FloatingMemoji()
                .frame(width: 160, height: 160)
                .padding(.bottom, 16)
            Text("Joshua Trommel")
                .font(.title.bold())
            Text("Vancouver, BC")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text("Software engineer building financial tools, health trackers, and native Mac apps.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(32)
    }
}

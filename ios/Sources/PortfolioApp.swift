import SwiftUI
import UIKit

@main
struct PortfolioApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

/// `projects.json` and `images/apps/` are bundled straight from the site (see `project.yml`),
/// so the app and `index.html` always list the same projects.
struct Shelf: Decodable, Identifiable {
    var id: String { shelf }
    let shelf: String
    let items: [Project]

    /// The items plus the similar projects that share their cards.
    var projects: [Project] { items.flatMap { [$0] + ($0.also ?? []) } }

    static let all: [Shelf] = {
        guard let url = Bundle.main.url(forResource: "projects", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return [] }
        return (try? JSONDecoder().decode([Shelf].self, from: data)) ?? []
    }()
}

struct Project: Decodable, Identifiable {
    var id: String { name }
    let name: String
    let url: URL
    let blurb: String
    let store: String?
    let source: URL?
    let icon: String?
    let also: [Project]?

    /// nil for the SVG icons, which UIImage can't draw.
    var image: UIImage? {
        guard let icon else { return nil }
        let file = (icon as NSString).lastPathComponent
        return UIImage(contentsOfFile: Bundle.main.bundlePath + "/apps/" + file)
    }

    /// Same rule as `card()` in `scripts/build.py`: App Store first, then GitHub.
    var get: (label: String, url: URL)? {
        if let store, let url = URL(string: "https://apps.apple.com/app/id" + store) { return ("App Store", url) }
        if let source { return ("GitHub", source) }
        return nil
    }
}

/// `--bulb` in `brand/tokens.css`.
private let bulb = Color(red: 1, green: 202 / 255, blue: 48 / 255)
/// `--r` in `scripts/page.html`.
private let card = RoundedRectangle(cornerRadius: 28, style: .continuous)

struct ContentView: View {
    private let shelves = Shelf.all

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 48) {
                VStack(spacing: 12) {
                    HeroView(total: projects.count)
                    facts
                }
                ForEach(shelves) { ShelfView(shelf: $0) }
                footer
            }
            .padding(12)
            .frame(maxWidth: 1068)
            .frame(maxWidth: .infinity)
        }
        .background(Color(.systemBackground))
    }

    private var projects: [Project] { shelves.flatMap(\.projects) }

    private var facts: some View {
        HStack(alignment: .top) {
            fact(projects.count, "projects")
            fact(projects.filter { $0.store != nil }.count, "on the App Store")
            fact(1, "person")
        }
        .padding(24)
        .background(Color(red: 16 / 255, green: 17 / 255, blue: 19 / 255), in: card)
    }

    private func fact(_ n: Int, _ label: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(n)").font(.largeTitle.bold()).foregroundStyle(bulb)
            Text(label).font(.subheadline).foregroundStyle(.white.opacity(0.65))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Made by\none person.").font(.largeTitle.bold())
            Text("Jaybulb is Joshua Trommel in Vancouver, BC.")
            HStack {
                Link("Site", destination: URL(string: "https://jaybulb.com")!)
                Link("GitHub", destination: URL(string: "https://github.com/nulljosh")!)
                Link("Email", destination: URL(string: "mailto:info@jaybulb.com")!)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .tint(.black)
        }
        .foregroundStyle(.black)
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(bulb, in: card)
    }
}

struct HeroView: View {
    let total: Int
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(spacing: 16) {
            // The still memoji with the site's icon bob, until there is a real Animoji export.
            Image("Memoji")
                .resizable()
                .scaledToFit()
                .frame(width: 144, height: 144)
                .phaseAnimator(reduceMotion ? [0.0] : [-1.0, 1.0]) { face, phase in
                    face
                        .rotationEffect(.degrees(phase * 3))
                        .offset(y: phase * 6)
                } animation: { _ in
                    .easeInOut(duration: 2.4)
                }
                .accessibilityHidden(true)
            Text("Jaybulb, by Joshua Trommel")
                .font(.footnote.weight(.semibold))
                .textCase(.uppercase)
                .foregroundStyle(.secondary)
            VStack(spacing: 0) {
                Text("Everything I make.")
                Text("On one page.")
                    .background(alignment: .bottom) {
                        bulb.opacity(0.6).frame(height: 14).offset(y: -4)
                    }
            }
            .font(.largeTitle.weight(.heavy))
            Text("\(total) apps, games and tools by one person in Vancouver, BC, including a programming language and a computer built from scratch.")
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, 24)
        .padding(.vertical, 48)
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemBackground), in: card)
    }
}

struct ShelfView: View {
    let shelf: Shelf

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(alignment: .firstTextBaseline) {
                Text(shelf.shelf).font(.title.bold()).accessibilityAddTraits(.isHeader)
                Spacer()
                Text("\(shelf.projects.count) \(shelf.projects.count == 1 ? "project" : "projects")")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 16, alignment: .top)], spacing: 32) {
                ForEach(shelf.items) { ProjectView(project: $0) }
            }
        }
        .padding(.horizontal, 8)
    }
}

struct ProjectView: View {
    let project: Project

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Link(destination: project.url) {
                VStack(alignment: .leading, spacing: 4) {
                    icon
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .frame(maxWidth: .infinity)
                        .frame(height: 140)
                        .background(Color(.secondarySystemBackground), in: card)
                        .padding(.bottom, 8)
                        .accessibilityHidden(true)
                    Text(project.name).font(.headline).foregroundStyle(Color(.label))
                    Text(project.blurb).font(.subheadline).foregroundStyle(Color(.secondaryLabel))
                }
                .multilineTextAlignment(.leading)
            }
            if let get = project.get {
                Link(get.label, destination: get.url)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color(.label))
                    .padding(.horizontal, 14)
                    .frame(minHeight: 32)
                    .background(Color(.secondarySystemBackground), in: Capsule())
                    .accessibilityLabel("\(project.name) on \(get.label == "GitHub" ? "GitHub" : "the App Store")")
            }
            ForEach(project.also ?? []) { other in
                Link(destination: other.url) {
                    VStack(alignment: .leading) {
                        Text(other.name).fontWeight(.semibold).foregroundStyle(Color(.label))
                        Text(other.blurb).foregroundStyle(Color(.secondaryLabel))
                    }
                    .font(.footnote)
                    .multilineTextAlignment(.leading)
                }
            }
        }
    }

    @ViewBuilder private var icon: some View {
        if let image = project.image {
            Image(uiImage: image).resizable().scaledToFill()
        } else {
            Image(systemName: "lightbulb.fill").font(.largeTitle).foregroundStyle(bulb)
        }
    }
}

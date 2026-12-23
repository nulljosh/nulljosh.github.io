import Foundation

/// One project from the site's `projects.json`, bundled by `project.yml`.
struct WorkItem: Decodable, Identifiable {
    var id: String { name }
    let name: String
    let url: URL
    let blurb: String
}

private struct Shelf: Decodable {
    let items: [WorkItem]
}

/// The part of `cadence/data.json` the ranking needs.
private struct Cadence: Decodable {
    struct Repo: Decodable {
        let name: String
        let commits30: Int
    }
    let projects: [Repo]
}

enum PortfolioData {
    /// Every project: the hand-picked first shelf, then the rest of all shelves together by
    /// commits in the past 30 days (`cadence/data.json`). Ties keep the `projects.json` order.
    /// The site sorts within each shelf instead, so the order can differ from the site.
    static let work: [WorkItem] = {
        let shelves = load([Shelf].self, "projects") ?? []
        let repos = load(Cadence.self, "data")?.projects ?? []
        let recent = Dictionary(repos.map { ($0.name, $0.commits30) }, uniquingKeysWith: max)
        let rest = shelves.dropFirst().flatMap(\.items).enumerated().map { offset, item in
            let repo = item.url.host()?.split(separator: ".").first.map(String.init) ?? ""
            return (offset: offset, commits: recent[repo] ?? 0, item: item)
        }
        let ranked = rest.sorted { ($1.commits, $0.offset) < ($0.commits, $1.offset) }
        return (shelves.first?.items ?? []) + ranked.map { $0.item }
    }()

    private static func load<T: Decodable>(_ type: T.Type, _ name: String) -> T? {
        guard let url = Bundle.main.url(forResource: name, withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    static let name = "Joshua Trommel"
    static let location = "Vancouver, BC"
    static let bio = "Software engineer building financial tools, health trackers, and native Mac apps."
    static let email = "jatrommel@gmail.com"
    static let phone = "778-201-4533"
}

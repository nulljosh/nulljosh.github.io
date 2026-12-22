import Foundation

/// A hand-kept short work list for the watch. The site and the iOS app both read
/// `projects.json` instead; this copy has to be updated by hand.
struct WorkItem: Identifiable {
    var id: String { name }
    let name: String
    let meta: String
}

enum PortfolioData {
    static let work: [WorkItem] = [
        WorkItem(name: "Epiphany", meta: "Web · iOS · macOS · watchOS"),
        WorkItem(name: "Talli", meta: "Web · iOS · watchOS"),
        WorkItem(name: "Voxprint", meta: "Web · iOS · macOS"),
        WorkItem(name: "Hikko", meta: "Web · iOS · macOS · watchOS"),
        WorkItem(name: "Healstack", meta: "Web · iOS"),
        WorkItem(name: "Lexly", meta: "Web · iOS · macOS"),
        WorkItem(name: "Litigate", meta: "Web · iOS · macOS"),
        WorkItem(name: "Quotable", meta: "Web · iOS"),
        WorkItem(name: "NYC", meta: "iOS · macOS"),
        WorkItem(name: "Wiretext", meta: "Web · iOS · macOS"),
        WorkItem(name: "Curvely", meta: "Web · iOS · macOS"),
        WorkItem(name: "Nimble", meta: "macOS"),
    ]

    static let name = "Joshua Trommel"
    static let location = "Vancouver, BC"
    static let bio = "Software engineer building financial tools, health trackers, and native Mac apps."
    static let email = "jatrommel@gmail.com"
    static let phone = "778-201-4533"
}

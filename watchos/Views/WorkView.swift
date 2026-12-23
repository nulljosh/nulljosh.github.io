import SwiftUI

/// Every project on the site, trimmed to the two fields that fit a watch face: name and
/// blurb. `PortfolioData.work` does the ranking.
struct WorkView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                Text("Work")
                    .font(.headline)
                Text("\(PortfolioData.work.count) projects")
                    .font(.caption2)
                    .foregroundStyle(.secondary)

                Divider().padding(.vertical, 2)

                ForEach(PortfolioData.work) { item in
                    VStack(alignment: .leading, spacing: 1) {
                        Text(item.name)
                            .font(.caption.weight(.medium))
                        Text(item.blurb)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 3)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 4)
        }
    }
}

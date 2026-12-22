import SwiftUI

/// The site's `.float` / `@keyframes bob` from `scripts/page.html`, ported: 10pt of drift
/// and 1.2 degrees of tilt either way, 7s per swing. Holds still under Reduce Motion.
struct FloatingMemoji: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        if reduceMotion {
            memoji
        } else {
            memoji.phaseAnimator([-1.0, 1.0]) { view, swing in
                view
                    .rotationEffect(.degrees(swing * 1.2))
                    .offset(y: swing * 5)
            } animation: { _ in
                .easeInOut(duration: 7)
            }
        }
    }

    private var memoji: some View {
        Image("Memoji")
            .resizable()
            .scaledToFit()
            .accessibilityHidden(true)
    }
}

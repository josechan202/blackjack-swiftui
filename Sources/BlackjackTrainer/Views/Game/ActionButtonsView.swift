import SwiftUI

struct ActionButtonsView: View {
    let onHit: () -> Void
    let onStand: () -> Void

    var body: some View {
        HStack(spacing: 20) {
            Button("Hit", action: onHit).buttonStyle(.borderedProminent).tint(.blue)
            Button("Stand", action: onStand).buttonStyle(.borderedProminent).tint(.red)
        }
    }
}

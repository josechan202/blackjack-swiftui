import SwiftUI

struct SystemDetailView: View {
    let system: CountingSystem

    var body: some View {
        Text(system.name)
    }
}

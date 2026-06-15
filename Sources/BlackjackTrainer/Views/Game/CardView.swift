import SwiftUI

struct CardView: View {
    let card: Card

    var body: some View {
        Text("\(card.rank.displayName)\(card.suit.symbol)")
    }
}

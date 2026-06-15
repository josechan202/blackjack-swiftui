import SwiftUI

struct HandView: View {
    let hand: Hand

    var body: some View {
        HStack {
            ForEach(hand.cards) { card in
                CardView(card: card)
            }
        }
    }
}

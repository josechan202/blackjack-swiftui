import SwiftUI

struct CardView: View {
    let card: Card
    var width: CGFloat = 70
    var height: CGFloat = 100

    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(card.isFaceDown ? Color.blue : Color.white)
            .frame(width: width, height: height)
            .overlay {
                if !card.isFaceDown {
                    VStack {
                        Text(card.rank.displayName)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(card.suit.isRed ? .red : .black)
                        Text(card.suit.symbol)
                            .font(.system(size: 18))
                            .foregroundColor(card.suit.isRed ? .red : .black)
                    }
                } else {
                    Image(systemName: "suit.spade.fill")
                        .foregroundColor(.white)
                        .font(.title)
                }
            }
            .shadow(radius: 4)
    }
}

import SwiftUI

struct RankDistributionView: View {
    let rankCounts: [Rank: Int]
    let deckCount: Int
    let displayRanks: [Rank] = [.ace, .ten, .nine, .eight, .seven, .six, .five, .four, .three, .two]

    var body: some View {
        HStack(spacing: 2) {
            ForEach(displayRanks, id: \.self) { rank in
                // Fallback: deckCount * 4 = full count per rank (matches CountingEngine initial state)
                let count = rankCounts[rank] ?? (deckCount * 4)
                let ratio = Double(count) / Double(deckCount * 4)
                VStack(spacing: 1) {
                    Text("\(count)").font(.system(size: 7)).foregroundColor(.white)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hue: ratio * 0.33, saturation: 0.8, brightness: 0.9))
                        .frame(width: 14, height: 24)
                    Text(rank.displayName).font(.system(size: 7)).foregroundColor(.white.opacity(0.7))
                }
            }
        }
    }
}

import Foundation

enum BJAction {
    case hit, stand, doubleDown, split, surrender
}

struct BasicStrategy {
    /// Returns the standard 6-deck basic strategy action for the given hand and dealer upcard.
    static func action(
        playerHand: Hand,
        dealerUpcard: Card,
        canDouble: Bool = true,
        canSurrender: Bool = true
    ) -> BJAction {
        let dealer = dealerUpcard.rank

        // --- Pairs ---
        if playerHand.isPair, let pairRank = playerHand.cards.first?.rank {
            if let splitAction = pairAction(pairRank: pairRank, dealer: dealer) {
                return splitAction
            }
        }

        // --- Soft totals ---
        if playerHand.isSoft {
            return softAction(
                total: playerHand.total,
                dealer: dealer,
                canDouble: canDouble
            )
        }

        // --- Hard totals ---
        return hardAction(
            total: playerHand.total,
            dealer: dealer,
            canDouble: canDouble,
            canSurrender: canSurrender
        )
    }

    // MARK: - Pair splitting

    private static func pairAction(pairRank: Rank, dealer: Rank) -> BJAction? {
        switch pairRank {
        case .ace:
            return .split                               // always split aces
        case .eight:
            return .split                               // always split 8s
        case .five:
            return nil                                  // never split 5s — fall through to hard 10
        case .ten, .jack, .queen, .king:
            return nil                                  // never split 10-value cards — fall through to stand
        case .two, .three:
            // Split vs 2-7
            return dealerValue(dealer) <= 7 ? .split : nil
        case .four:
            // Split vs 5-6 only
            return (dealerValue(dealer) == 5 || dealerValue(dealer) == 6) ? .split : nil
        case .six:
            // Split vs 2-6
            return dealerValue(dealer) <= 6 ? .split : nil
        case .seven:
            // Split vs 2-7
            return dealerValue(dealer) <= 7 ? .split : nil
        case .nine:
            // Split vs 2-6, 8-9; stand vs 7, 10, A
            let dv = dealerValue(dealer)
            if dv == 7 || dv >= 10 { return nil }
            return .split
        }
    }

    // MARK: - Soft totals

    private static func softAction(total: Int, dealer: Rank, canDouble: Bool) -> BJAction {
        let dv = dealerValue(dealer)

        switch total {
        case 21...:
            return .stand                               // soft 21+ (blackjack handled above layer)
        case 19...:
            return .stand                               // soft 19-20: always stand
        case 18:
            // Double vs 3-6; stand vs 2/7/8; hit vs 9/10/A
            if dv >= 3 && dv <= 6 { return canDouble ? .doubleDown : .stand }
            if dv == 2 || dv == 7 || dv == 8 { return .stand }
            return .hit
        case 17:
            // Double vs 3-6; else hit
            if dv >= 3 && dv <= 6 { return canDouble ? .doubleDown : .hit }
            return .hit
        case 15, 16:
            // Double vs 4-6; else hit
            if dv >= 4 && dv <= 6 { return canDouble ? .doubleDown : .hit }
            return .hit
        case 13, 14:
            // Double vs 5-6; else hit
            if dv >= 5 && dv <= 6 { return canDouble ? .doubleDown : .hit }
            return .hit
        default:
            return .hit
        }
    }

    // MARK: - Hard totals

    private static func hardAction(total: Int, dealer: Rank, canDouble: Bool, canSurrender: Bool) -> BJAction {
        let dv = dealerValue(dealer)

        switch total {
        case 21...:
            return .stand
        case 17...:
            return .stand
        case 16:
            // Surrender vs 9/10/A if allowed
            if canSurrender && dv >= 9 { return .surrender }
            if dv <= 6 { return .stand }
            return .hit
        case 15:
            // Surrender vs 10 only
            if canSurrender && dv == 10 { return .surrender }
            if dv <= 6 { return .stand }
            return .hit
        case 13, 14:
            if dv <= 6 { return .stand }
            return .hit
        case 12:
            if dv >= 4 && dv <= 6 { return .stand }
            return .hit
        case 11:
            // Double vs 2-10; hit vs A
            if dv <= 10 { return canDouble ? .doubleDown : .hit }
            return .hit
        case 10:
            // Double vs 2-9; hit vs 10/A
            if dv <= 9 { return canDouble ? .doubleDown : .hit }
            return .hit
        case 9:
            // Double vs 3-6; else hit
            if dv >= 3 && dv <= 6 { return canDouble ? .doubleDown : .hit }
            return .hit
        default:
            // 8 and below: always hit
            return .hit
        }
    }

    // MARK: - Dealer value helper

    /// Numeric dealer upcard value (Ace = 11, face cards = 10).
    private static func dealerValue(_ rank: Rank) -> Int {
        rank.value
    }
}

import Testing
@testable import BlackjackTrainer

// MARK: - Helper builders

private func hand(_ pairs: (Rank, Suit)...) -> Hand {
    Hand(cards: pairs.map { Card(rank: $0.0, suit: $0.1) })
}

private func card(_ rank: Rank) -> Card {
    Card(rank: rank, suit: .spades)
}

// MARK: - BasicStrategy Tests

@Test func alwaysSplitAces() {
    let h = hand((.ace, .spades), (.ace, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.seven))
    #expect(action == .split)
}

@Test func alwaysSplitEights() {
    let h = hand((.eight, .spades), (.eight, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.ten))
    #expect(action == .split)
}

@Test func neverSplit5s() {
    let h = hand((.five, .spades), (.five, .hearts))
    // 5+5=10, should double vs 2-9 (not split)
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.six))
    #expect(action != .split)
}

@Test func neverSplit10s() {
    let h = hand((.ten, .spades), (.ten, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.six))
    #expect(action == .stand)
}

@Test func hard17AlwaysStand() {
    let h = hand((.ten, .spades), (.seven, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.ace))
    #expect(action == .stand)
}

@Test func soft18vs6Double() {
    // Ace + 7 = soft 18
    let h = hand((.ace, .spades), (.seven, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.six))
    #expect(action == .doubleDown)
}

@Test func soft18vs7Stand() {
    let h = hand((.ace, .spades), (.seven, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.seven))
    #expect(action == .stand)
}

@Test func soft18vs9Hit() {
    let h = hand((.ace, .spades), (.seven, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.nine))
    #expect(action == .hit)
}

@Test func hard16vs10Surrender() {
    let h = hand((.ten, .spades), (.six, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.ten))
    #expect(action == .surrender)
}

@Test func hard16vs7Hit() {
    let h = hand((.ten, .spades), (.six, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.seven))
    #expect(action == .hit)
}

@Test func hard16vs6Stand() {
    let h = hand((.ten, .spades), (.six, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.six))
    #expect(action == .stand)
}

@Test func hard11vs5Double() {
    let h = hand((.seven, .spades), (.four, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.five))
    #expect(action == .doubleDown)
}

@Test func hard11vsAceHit() {
    let h = hand((.seven, .spades), (.four, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.ace))
    #expect(action == .hit)
}

@Test func hard8AlwaysHit() {
    let h = hand((.five, .spades), (.three, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.six))
    #expect(action == .hit)
}

@Test func hard12vs4Stand() {
    let h = hand((.ten, .spades), (.two, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.four))
    #expect(action == .stand)
}

@Test func hard12vs3Hit() {
    let h = hand((.ten, .spades), (.two, .hearts))
    let action = BasicStrategy.action(playerHand: h, dealerUpcard: card(.three))
    #expect(action == .hit)
}

// MARK: - BetSizing Tests

@Test func betSizingTC2Returns2x() {
    let result = BetSizing.recommended(trueCount: 2.0, minBet: 10)
    #expect(result == 20)
}

@Test func betSizingTC5Returns8x() {
    let result = BetSizing.recommended(trueCount: 5.0, minBet: 10)
    #expect(result == 80)
}

@Test func betSizingTC1ReturnsMinBet() {
    let result = BetSizing.recommended(trueCount: 1.0, minBet: 10)
    #expect(result == 10)
}

@Test func betSizingTC3Returns4x() {
    let result = BetSizing.recommended(trueCount: 3.0, minBet: 10)
    #expect(result == 40)
}

@Test func betSizingTC4Returns6x() {
    let result = BetSizing.recommended(trueCount: 4.0, minBet: 10)
    #expect(result == 60)
}

import Testing
@testable import BlackjackTrainer

@Test func handValueWithSoftAce() {
    var hand = Hand()
    hand.add(Card(rank: .ace, suit: .spades))
    hand.add(Card(rank: .six, suit: .hearts))
    // Soft 17: ace = 11, six = 6 → total 17 (soft)
    #expect(hand.value == 17)
    #expect(hand.isSoft == true)
}

@Test func handBustConvertAce() {
    var hand = Hand()
    hand.add(Card(rank: .ace, suit: .spades))
    hand.add(Card(rank: .king, suit: .hearts))
    hand.add(Card(rank: .five, suit: .clubs))
    // 11 + 10 + 5 = 26 → ace becomes 1 → 16
    #expect(hand.value == 16)
    #expect(hand.isBusted == false)
}

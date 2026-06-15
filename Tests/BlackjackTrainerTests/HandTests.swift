import Testing
@testable import BlackjackTrainer

@Test func cardValueAceIsEleven() {
    let ace = Card(rank: .ace, suit: .spades, isFaceDown: false)
    #expect(ace.value == 11)
}
@Test func deckHas52CardsPerDeck() {
    let deck = Shoe(deckCount: 2)
    #expect(deck.cards.count == 104)
}
@Test func shuffledDeckHasSameCards() {
    var deck = Shoe(deckCount: 1)
    let original = deck.cards
    deck.shuffle()
    #expect(deck.cards.count == 52)
    #expect(Set(deck.cards.map(\.id)) == Set(original.map(\.id)))
}
@Test func handSoftTotalWithAce() {
    let hand = Hand(cards: [
        Card(rank: .ace, suit: .spades),
        Card(rank: .six, suit: .hearts)
    ])
    #expect(hand.total == 17)
    #expect(hand.isSoft == true)
}
@Test func handBustWhenOver21() {
    let hand = Hand(cards: [
        Card(rank: .ten, suit: .spades),
        Card(rank: .nine, suit: .hearts),
        Card(rank: .five, suit: .clubs)
    ])
    #expect(hand.isBust == true)
}
@Test func blackjackDetected() {
    let hand = Hand(cards: [Card(rank: .ace, suit: .spades), Card(rank: .king, suit: .hearts)])
    #expect(hand.isBlackjack == true)
}
@Test func heatIncrementsOnLargeBetSpread() {
    let vm = HeatViewModel()
    vm.reportBet(minBet: 10, currentBet: 100) // 10×
    #expect(vm.state.level == 40)
}

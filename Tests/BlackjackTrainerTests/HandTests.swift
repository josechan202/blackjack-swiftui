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

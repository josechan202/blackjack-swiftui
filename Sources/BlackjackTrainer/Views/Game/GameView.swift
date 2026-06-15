import SwiftUI

struct GameView: View {
    @State private var countingVM = CountingViewModel()
    @State private var heatVM = HeatViewModel()
    @State private var gameVM: GameViewModel

    init() {
        let cvm = CountingViewModel()
        let hvm = HeatViewModel()
        _gameVM = State(wrappedValue: GameViewModel(countingVM: cvm, heatVM: hvm))
        _countingVM = State(wrappedValue: cvm)
        _heatVM = State(wrappedValue: hvm)
    }

    var body: some View {
        ZStack {
            Color.green.opacity(0.8).ignoresSafeArea()

            VStack(spacing: 16) {
                // Dealer hand
                VStack {
                    Text("Dealer").foregroundColor(.white)
                    HStack {
                        ForEach(gameVM.dealerHand.cards) { CardView(card: $0) }
                    }
                }

                Spacer()

                // Player hand
                VStack {
                    Text("You — \(gameVM.playerHand.total)").foregroundColor(.white)
                    HStack {
                        ForEach(gameVM.playerHand.cards) { CardView(card: $0) }
                    }
                }

                // Actions
                switch gameVM.phase {
                case .betting:
                    BettingView(minBet: gameVM.rules.minBet, maxBet: gameVM.rules.maxBet) { bet in
                        gameVM.placeBet(bet)
                        gameVM.dealInitialCards()
                    }
                case .playerTurn:
                    ActionButtonsView(
                        onHit: { gameVM.hit() },
                        onStand: { gameVM.stand() }
                    )
                case .dealerTurn:
                    Text("Dealer's turn...").foregroundColor(.white)
                case .roundComplete:
                    Button("Next Round") { gameVM.newRound() }
                        .buttonStyle(.borderedProminent)
                }

                Text("Bankroll: $\(Int(gameVM.player.bankroll))").foregroundColor(.white)
            }
            .padding()

            // HUD overlay
            if countingVM.isEnabled {
                VStack {
                    HStack {
                        Spacer()
                        CountHUDView(countingVM: countingVM, heatVM: heatVM)
                            .padding()
                    }
                    Spacer()
                }
            }
        }
        .navigationTitle("Blackjack")
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button(countingVM.isEnabled ? "Hide HUD" : "Show HUD") {
                    countingVM.isEnabled.toggle()
                }
            }
        }
    }
}

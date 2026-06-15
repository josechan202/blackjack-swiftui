import SwiftUI

struct AutoplayView: View {
    @State private var vm = AutoplayViewModel()

    var body: some View {
        ZStack {
            Color.green.opacity(0.8).ignoresSafeArea()

            VStack(spacing: 16) {

                // --- Annotation card ---
                Text(vm.annotation)
                    .font(.callout)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black)
                    .padding(12)
                    .background(Color.yellow.opacity(0.9))
                    .cornerRadius(10)
                    .padding(.horizontal)

                // --- Stats row ---
                HStack(spacing: 24) {
                    VStack {
                        Text("Bankroll")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text("$\(Int(vm.bankroll))")
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                    VStack {
                        Text("Bet")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text("$\(Int(vm.currentBet))")
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                    VStack {
                        Text("Hands")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text("\(vm.handsPlayed)")
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)

                Spacer()

                // --- Card display ---
                VStack(spacing: 12) {
                    VStack(spacing: 4) {
                        Text("Dealer")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text(handText(vm.dealerHand))
                            .font(.system(size: 28, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(10)

                    VStack(spacing: 4) {
                        Text("Player  (\(vm.playerHand.total > 0 ? "\(vm.playerHand.total)" : "-"))")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text(handText(vm.playerHand))
                            .font(.system(size: 28, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(10)
                }

                Spacer()

                // --- Speed picker ---
                Picker("Speed", selection: $vm.speed) {
                    ForEach(AutoplaySpeed.allCases, id: \.self) { s in
                        Text(s.rawValue).tag(s)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .onChange(of: vm.speed) { _, newSpeed in
                    vm.setSpeed(newSpeed)
                }

                // --- Start / Stop button ---
                Button {
                    if vm.isRunning { vm.stop() } else { vm.start() }
                } label: {
                    Label(
                        vm.isRunning ? "Stop" : "Start AI Play",
                        systemImage: vm.isRunning ? "stop.circle.fill" : "play.circle.fill"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(vm.isRunning ? Color.red : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
            .padding(.top)
        }
        .navigationTitle("AI Play")
    }

    // MARK: - Helpers

    private func handText(_ hand: Hand) -> String {
        guard !hand.cards.isEmpty else { return "—" }
        return hand.cards.map { card in
            card.isFaceDown ? "[?]" : "\(card.rank.displayName)\(card.suit.symbol)"
        }.joined(separator: " ")
    }
}

import Testing
@testable import BlackjackTrainer

@Test func flashDrillCorrectAnswerIncrements() {
    let vm = FlashDrillViewModel(system: .hiLo)
    let expected = vm.expectedTag
    vm.submitAnswer(expected)
    #expect(vm.correct == 1)
}

@Test func flashDrillIncorrectAnswerIncrements() {
    let vm = FlashDrillViewModel(system: .hiLo)
    let expected = vm.expectedTag
    let wrong = expected + 1
    vm.submitAnswer(wrong)
    #expect(vm.incorrect == 1)
}

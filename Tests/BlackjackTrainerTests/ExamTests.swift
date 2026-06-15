import Testing
@testable import BlackjackTrainer

@Test func examSubmitIncreasesIndex() {
    let vm = ExamViewModel(system: .hiLo)
    #expect(vm.currentIndex == 0)
    vm.submit(0)
    #expect(vm.currentIndex == 1)
}

@Test func examCertTierNilWhenIncomplete() {
    let vm = ExamViewModel(system: .hiLo)
    #expect(vm.certTier == nil)
}

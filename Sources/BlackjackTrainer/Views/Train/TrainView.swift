import SwiftUI
struct TrainView: View {
    var body: some View {
        List {
            NavigationLink("Flash Drill") { FlashDrillView() }
            NavigationLink("RC Sprint") { RCSprintView() }
            NavigationLink("TC Conversion") { TCConversionView() }
            NavigationLink("Exam Mode") { ExamView() }
        }
        .navigationTitle("Training")
    }
}

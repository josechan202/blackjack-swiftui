import SwiftUI

struct NumpadView: View {
    let onSubmit: (Int) -> Void
    @State private var input = ""

    var body: some View {
        VStack(spacing: 8) {
            Text(input.isEmpty ? "Enter RC" : input)
                .font(.title).bold()
                .frame(minWidth: 100)
                .padding(8)
                .background(Color.secondary.opacity(0.2))
                .cornerRadius(8)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 8) {
                ForEach(["7","8","9","4","5","6","1","2","3","-","0","⌫"], id: \.self) { key in
                    Button(key) { handleKey(key) }
                        .buttonStyle(.borderedProminent)
                        .tint(key == "-" ? .orange : .blue)
                }
            }
            Button("Submit") {
                if let val = Int(input) { onSubmit(val); input = "" }
            }
            .buttonStyle(.borderedProminent).tint(.green)
            .disabled(Int(input) == nil)
        }
        .padding(.horizontal)
    }

    private func handleKey(_ key: String) {
        switch key {
        case "⌫": if !input.isEmpty { input.removeLast() }
        case "-":
            if input.isEmpty { input = "-" }
            else if input == "-" { input = "" }
        default: input += key
        }
    }
}

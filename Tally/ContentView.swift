import SwiftUI

struct ContentView: View {
    // Persists between launches
    @AppStorage("count") private var count = 0
    @AppStorage("step") private var step = 1
    @State private var showResetConfirm = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()

                Text("\(count)")
                    .font(.system(size: 120, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText(value: Double(count)))
                    .animation(.snappy, value: count)
                    .minimumScaleFactor(0.4)
                    .lineLimit(1)
                    .padding(.horizontal)

                HStack(spacing: 24) {
                    CircleButton(symbol: "minus", tint: .gray) {
                        count -= step
                    }
                    CircleButton(symbol: "plus", tint: .accentColor) {
                        count += step
                    }
                }

                Stepper("Step: \(step)", value: $step, in: 1...100)
                    .padding(.horizontal, 48)

                Spacer()
            }
            .navigationTitle("Tally")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Reset", role: .destructive) {
                        showResetConfirm = true
                    }
                    .disabled(count == 0)
                }
            }
            .confirmationDialog("Reset the count to 0?", isPresented: $showResetConfirm, titleVisibility: .visible) {
                Button("Reset", role: .destructive) { count = 0 }
            }
            .sensoryFeedback(.increase, trigger: count)
        }
    }
}

private struct CircleButton: View {
    let symbol: String
    let tint: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 36, weight: .semibold))
                .frame(width: 96, height: 96)
                .foregroundStyle(.white)
                .background(tint, in: Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(symbol == "plus" ? "Increase" : "Decrease")
    }
}

#Preview {
    ContentView()
}

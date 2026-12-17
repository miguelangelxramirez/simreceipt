// Tiny SwiftUI app used for the simreceipt demo. Built with swiftc, no Xcode project.
import SwiftUI

@main
struct TipjarApp: App {
    var body: some Scene { WindowGroup { CheckoutView() } }
}

struct CheckoutView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Order") {
                    row("Espresso", "$3.20")
                    row("Croissant", "$2.90")
                    row("Tip", "$1.00")
                }
                Section {
                    row("Total", "$7.10").bold()
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button(action: {}) {
                    Text("Pay with card")
                        .font(.headline)
                        .foregroundStyle(Color(white: 0.82))          // UI-BUG: low contrast
                        .frame(maxWidth: 140)                          // UI-BUG: button too narrow
                        .padding(.vertical, 14)
                        .background(Color(white: 0.93), in: .rect(cornerRadius: 14))
                }
                .padding()
            }
            .navigationTitle("Checkout")
        }
    }

    func row(_ title: String, _ price: String) -> some View {
        HStack { Text(title); Spacer(); Text(price).monospacedDigit() }
    }
}

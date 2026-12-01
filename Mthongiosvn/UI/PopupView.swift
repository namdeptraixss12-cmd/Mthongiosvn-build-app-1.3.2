import SwiftUI

struct PopupView: View {
    @EnvironmentObject var logger: Logger
    @State private var statusText: String = "Mthongiosvn Studio Ready"

    var body: some View {
        VStack(spacing: 16) {
            Text("System Notice")
                .font(.title2.bold())
            Text("Mthongiosvn Studio Security Notice")
                .font(.caption)
                .foregroundColor(.secondary)
            Text(statusText)
                .font(.footnote.monospaced())
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.08))
                .cornerRadius(8)
            Button("Execute") {
                statusText = "Executed (verifyKey) • Ready"
                logger.log("[PopupView] Executed verifyKey")
            }
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .foregroundColor(.black)
        }
        .padding()
        .navigationTitle("System Notice")
    }
}

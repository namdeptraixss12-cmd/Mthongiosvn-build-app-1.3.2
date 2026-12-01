import SwiftUI

struct TrollHelperOTAView: View {
    @EnvironmentObject var logger: Logger
    @State private var statusText: String = "Mthongiosvn Studio Ready"

    var body: some View {
        VStack(spacing: 16) {
            Text("TrollHelper OTA")
                .font(.title2.bold())
            Text("OTA Helper Registration")
                .font(.caption)
                .foregroundColor(.secondary)
            Text(statusText)
                .font(.footnote.monospaced())
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.08))
                .cornerRadius(8)
            Button("Execute") {
                statusText = "Executed (update_embedded_binary) • Ready"
                logger.log("[TrollHelperOTAView] Executed update_embedded_binary")
            }
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .foregroundColor(.black)
        }
        .padding()
        .navigationTitle("TrollHelper OTA")
    }
}

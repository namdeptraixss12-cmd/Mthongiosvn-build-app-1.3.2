import SwiftUI

struct PersistenceHelperView: View {
    @EnvironmentObject var logger: Logger
    @State private var statusText: String = "Mthongiosvn Studio Ready"

    var body: some View {
        VStack(spacing: 16) {
            Text("Persistence Helper")
                .font(.title2.bold())
            Text("System App Persistence Binding")
                .font(.caption)
                .foregroundColor(.secondary)
            Text(statusText)
                .font(.footnote.monospaced())
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.08))
                .cornerRadius(8)
            Button("Execute") {
                statusText = "Executed (spawn_root_process) • Ready"
                logger.log("[PersistenceHelperView] Executed spawn_root_process")
            }
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .foregroundColor(.black)
        }
        .padding()
        .navigationTitle("Persistence Helper")
    }
}

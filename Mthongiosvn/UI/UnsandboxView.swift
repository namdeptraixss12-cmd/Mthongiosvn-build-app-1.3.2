import SwiftUI

struct UnsandboxView: View {
    @EnvironmentObject var logger: Logger
    @State private var statusText: String = "Mthongiosvn Studio Ready"

    var body: some View {
        VStack(spacing: 16) {
            Text("Unsandbox")
                .font(.title2.bold())
            Text("Container Escape & Sandbox Token")
                .font(.caption)
                .foregroundColor(.secondary)
            Text(statusText)
                .font(.footnote.monospaced())
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.08))
                .cornerRadius(8)
            Button("Execute") {
                statusText = "Executed (container_copy_sandbox_token) • Ready"
                logger.log("[UnsandboxView] Executed container_copy_sandbox_token")
            }
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .foregroundColor(.black)
        }
        .padding()
        .navigationTitle("Unsandbox")
    }
}

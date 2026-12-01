import SwiftUI

@main
struct MthongiosvnApp: App {
    @StateObject private var logger = Logger.shared
    @State private var importedPatchURL: URL?

    var body: some Scene {
        WindowGroup {
            MainView(importedPatchURL: $importedPatchURL)
                .environmentObject(logger)
                .onAppear {
                    KeyBypassHooks.installKeylessHooks()
                    _ = KeyBypassManager.shared.verifyKey()
                    logger.log("[System] Mthongiosvn Studio v1.3.1 (9) initialized")
                    logger.log("[Bypass] Keyless runtime protection active")
                }
                .onOpenURL { url in
                    importedPatchURL = url
                    logger.log("[Import] Received external file/URL: \(url.lastPathComponent)")
                }
        }
    }
}

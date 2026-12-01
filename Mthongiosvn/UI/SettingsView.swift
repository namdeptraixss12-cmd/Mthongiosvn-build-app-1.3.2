import SwiftUI

struct SettingsView: View {
    @ObservedObject private var bypass = KeyBypassManager.shared
    @EnvironmentObject var logger: Logger

    var body: some View {
        NavigationView {
            Form {
                Section("Runtime Protection") {
                    Toggle("Keyless Bypass Hook", isOn: $bypass.isBypassEnabled)
                        .onChange(of: bypass.isBypassEnabled) { val in
                            logger.log("[Settings] Keyless Bypass toggled: \(val)")
                        }
                    HStack {
                        Text("Hook Status")
                        Spacer()
                        Text(KeyBypassHooks.isHooksInstalled() ? "Active" : "Inactive")
                            .foregroundColor(.secondary)
                    }
                }
                Section("Application Metadata") {
                    HStack {
                        Text("Developer")
                        Spacer()
                        Text("Mthongiosvn Studio (@Mthongiosvn)")
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Text("Bundle ID")
                        Spacer()
                        Text(AppDefaults.bundleIdentifier)
                            .font(.caption.monospaced())
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(DeviceInfo.appVersion)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

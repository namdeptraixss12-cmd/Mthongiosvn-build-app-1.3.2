import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationView {
            List {
                Section("Core Utilities") {
                    NavigationLink(destination: UnsandboxView()) {
                        Label("Unsandbox Container", systemImage: "shippingbox")
                    }
                    NavigationLink(destination: TrollHelperOTAView()) {
                        Label("TrollHelper OTA", systemImage: "arrow.down.app")
                    }
                    NavigationLink(destination: PersistenceHelperView()) {
                        Label("Persistence Helper", systemImage: "arrow.triangle.2.circlepath")
                    }
                }
                Section("Information") {
                    NavigationLink(destination: PopupView()) {
                        Label("Notice & Alerts", systemImage: "bell.badge")
                    }
                    NavigationLink(destination: CreditsView()) {
                        Label("Credits (@Mthongiosvn)", systemImage: "person.crop.circle.badge.checkmark")
                    }
                }
            }
            .navigationTitle("Tools")
        }
    }
}

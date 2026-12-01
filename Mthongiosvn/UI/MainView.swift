import SwiftUI
import UniformTypeIdentifiers

struct MainView: View {
    @Binding var importedPatchURL: URL?
    @EnvironmentObject var logger: Logger
    @State private var selectedTab: Int = 0
    @State private var isImporterPresented: Bool = false
    @State private var stagedFilePath: String = ""
    @State private var statusBanner: String = "Mthongiosvn Studio Ready"

    var body: some View {
        TabView(selection: $selectedTab) {
            dashboardTab
                .tabItem {
                    Label("Main", systemImage: "square.stack.3d.up.fill")
                }
                .tag(0)

            MenuView()
                .tabItem {
                    Label("Tools", systemImage: "wrench.and.screwdriver.fill")
                }
                .tag(1)

            LogView()
                .tabItem {
                    Label("Console", systemImage: "terminal.fill")
                }
                .tag(2)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "slider.horizontal.3")
                }
                .tag(3)
        }
        .tint(.white)
        .preferredColorScheme(.dark)
        .fileImporter(
            isPresented: $isImporterPresented,
            allowedContentTypes: [.data, .item],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                if let url = urls.first {
                    handleImportedFile(url)
                }
            case .failure(let error):
                logger.log("[Import] Failed: \(error.localizedDescription)")
            }
        }
        .onChange(of: importedPatchURL) { newURL in
            if let url = newURL {
                handleImportedFile(url)
            }
        }
    }

    private var dashboardTab: some View {
        NavigationView {
            ZStack {
                Color.obsidianBase.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 16) {
                        // Header Card
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "shield.lefthalf.filled")
                                    .font(.title2)
                                    .foregroundColor(.white)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Mthongiosvn")
                                        .font(.title3.bold())
                                        .foregroundColor(.white)
                                    Text("Mthongiosvn Studio • @Mthongiosvn")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Text("v\(DeviceInfo.appVersion)")
                                    .font(.caption.monospaced())
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(Color.white.opacity(0.12))
                                    .clipShape(Capsule())
                            }

                            Divider().background(Color.white.opacity(0.15))

                            HStack {
                                Label("iOS \(DeviceInfo.systemVersion)", systemImage: "iphone")
                                Spacer()
                                Label(DeviceInfo.deviceModel, systemImage: "cpu")
                                Spacer()
                                Label(KeyBypassHooks.isHooksInstalled() ? "Bypass ON" : "Bypass OFF", systemImage: "checkmark.seal.fill")
                            }
                            .font(.caption.monospaced())
                            .foregroundColor(.silverAccent)
                        }
                        .padding()
                        .background(Color.glassSurface)
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.glassBorder, lineWidth: 1))
                        .cornerRadius(18)

                        // Patch Package Importer Card
                        VStack(alignment: .leading, spacing: 12) {
                            Text("PATCH PACKAGE (.3105)")
                                .font(.caption.bold())
                                .foregroundColor(.gray)

                            Text(stagedFilePath.isEmpty ? "Chưa chọn gói patch (.3105)" : URL(fileURLWithPath: stagedFilePath).lastPathComponent)
                                .font(.subheadline.monospaced())
                                .foregroundColor(.white)
                                .lineLimit(1)

                            HStack(spacing: 10) {
                                Button {
                                    isImporterPresented = true
                                } label: {
                                    Label("Chọn File", systemImage: "folder.badge.plus")
                                        .font(.subheadline.weight(.semibold))
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(Color.white)
                                        .foregroundColor(.black)
                                        .cornerRadius(12)
                                }

                                Button {
                                    executeInstall()
                                } label: {
                                    Label("Cài Đặt", systemImage: "arrow.down.circle.fill")
                                        .font(.subheadline.weight(.semibold))
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(Color.white.opacity(0.14))
                                        .foregroundColor(.white)
                                        .cornerRadius(12)
                                }
                            }
                        }
                        .padding()
                        .background(Color.glassSurface)
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.glassBorder, lineWidth: 1))
                        .cornerRadius(18)

                        // System Operations
                        VStack(alignment: .leading, spacing: 10) {
                            Text("SYSTEM PIPELINE")
                                .font(.caption.bold())
                                .foregroundColor(.gray)

                            actionRow(title: "Escalate Privileges", subtitle: "escalate_to_root()", icon: "lock.open.fill") {
                                let target = stagedFilePath.isEmpty ? Bundle.main.bundlePath : stagedFilePath
                                let res = escalate_to_root(target)
                                statusBanner = res == 0 ? "Privilege check passed" : "Escalation returned \(res)"
                                logger.log("[Escalate] Result code: \(res)")
                            }

                            actionRow(title: "Remount RootFS", subtitle: "remount_rootfs_rw()", icon: "externaldrive.fill") {
                                let res = remount_rootfs_rw(Bundle.main.bundlePath)
                                statusBanner = res == 0 ? "Remount routine ready" : "Remount failed (\(res))"
                                logger.log("[Remount] Result code: \(res)")
                            }

                            actionRow(title: "Verify Runtime Keyless", subtitle: "KeyBypassHooks.m", icon: "network.badge.shield.half.filled") {
                                KeyBypassManager.shared.checkLicenseStatus { valid, msg in
                                    statusBanner = msg
                                    logger.log("[KeyBypass] valid=\(valid) — \(msg)")
                                }
                            }
                        }
                        .padding()
                        .background(Color.glassSurface)
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.glassBorder, lineWidth: 1))
                        .cornerRadius(18)

                        Text(statusBanner)
                            .font(.footnote.monospaced())
                            .foregroundColor(.gray)
                            .padding(.top, 4)
                    }
                    .padding()
                }
            }
            .navigationTitle("Mthongiosvn")
        }
    }

    private func actionRow(title: String, subtitle: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .frame(width: 32, height: 32)
                    .background(Color.white.opacity(0.12))
                    .foregroundColor(.white)
                    .cornerRadius(8)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.caption.monospaced())
                        .foregroundColor(.gray)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .cornerRadius(12)
        }
    }

    private func handleImportedFile(_ url: URL) {
        do {
            let staged = try ArchiveExtractor.stagePatchFile(from: url)
            stagedFilePath = staged.path
            statusBanner = "Staged: \(staged.lastPathComponent)"
            logger.log("[Stage] Copied to \(staged.path)")
        } catch {
            statusBanner = "Import error"
            logger.log("[Stage] Error: \(error.localizedDescription)")
        }
    }

    private func executeInstall() {
        guard !stagedFilePath.isEmpty else {
            statusBanner = "Vui lòng chọn tệp .3105 trước"
            logger.log("[Installer] Aborted: no staged file")
            return
        }
        let ok = InstallationManager.install(at: stagedFilePath)
        statusBanner = ok ? "Package validated & staged" : "Installation check failed"
        logger.log("[Installer] install(\(URL(fileURLWithPath: stagedFilePath).lastPathComponent)) -> \(ok)")
    }
}

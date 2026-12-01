import Foundation

final class InstallationManager {
    static func install(at path: String) -> Bool {
        guard FileManager.default.fileExists(atPath: path) else { return false }
        return install_ipa_payload(path) == 0
    }
}

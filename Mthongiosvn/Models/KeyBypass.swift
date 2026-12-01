import Foundation

/// Runtime License & Server Key Bypass Manager — Mthongiosvn Studio (@Mthongiosvn)
final class KeyBypassManager: ObservableObject {
    static let shared = KeyBypassManager()
    @Published var isBypassEnabled: Bool = true

    let blockedKeywords: [String] = [
        "verify", "checkkey", "getkey", "license",
        "hwid", "auth", "keyauth", "platoboost", "boost.ink"
    ]

    func verifyKey(_ key: String? = nil) -> Bool {
        return isBypassEnabled
    }

    func checkLicenseStatus(completion: @escaping (Bool, String) -> Void) {
        completion(true, "Keyless Bypass Active — Mthongiosvn Studio")
    }
}

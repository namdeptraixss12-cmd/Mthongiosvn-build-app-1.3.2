import Foundation
import UIKit

struct DeviceInfo {
    static var systemVersion: String { UIDevice.current.systemVersion }
    static var systemName: String { UIDevice.current.systemName }
    static var deviceModel: String {
        var sysinfo = utsname()
        uname(&sysinfo)
        return String(bytes: Data(bytes: &sysinfo.machine, count: Int(_SYS_NAMELEN)), encoding: .ascii)?
            .trimmingCharacters(in: .controlCharacters) ?? UIDevice.current.model
    }
    static var appVersion: String {
        let ver = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.3.1"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "9"
        return "\(ver) (\(build))"
    }
}

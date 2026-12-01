import SwiftUI

extension Color {
    static let glassSurface = Color.white.opacity(0.08)
    static let glassBorder = Color.white.opacity(0.22)
    static let silverAccent = Color(hex: "E5E5EA")
    static let obsidianBase = Color(hex: "09090B")

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        self.init(
            .sRGB,
            red: Double((int >> 16) & 0xFF) / 255.0,
            green: Double((int >> 8) & 0xFF) / 255.0,
            blue: Double(int & 0xFF) / 255.0,
            opacity: 1.0
        )
    }
}

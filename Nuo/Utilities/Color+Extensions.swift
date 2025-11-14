import SwiftUI

extension Color {
    static let primaryGreen = Color(hex: "#13ec6d")
    static let backgroundLight = Color(hex: "#f6f8f7")
    static let backgroundDark = Color(hex: "#102218")
    static let textMain = Color(hex: "#111814")
    static let textSecondary = Color(hex: "#9098A3")
    static let feedbackButton = Color(hex: "#66CCFF")

    // Chart Colors from Screen 7
    static let chartPurple = Color(hex: "#c084fc")
    static let chartYellow = Color(hex: "#facc15")
    static let chartBlue = Color(hex: "#60a5fa")
    static let chartOrange = Color(hex: "#fb923c")

    // All Bills Screen Colors
    static let primaryLightBlue = Color(hex: "#eaf0ff")
}

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb & 0xFF0000) >> 16) / 255.0
        let g = Double((rgb & 0x00FF00) >> 8) / 255.0
        let b = Double(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}

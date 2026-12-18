import SwiftUI

// Change these 4 colours to your exact Figma hex values.
extension Color {
    static let brandGreen  = Color(red: 0.13, green: 0.35, blue: 0.27)
    static let brandCream  = Color(red: 0.98, green: 0.96, blue: 0.91)
    static let brandInk    = Color(red: 0.10, green: 0.14, blue: 0.12)
    static let brandAccent = Color(red: 0.93, green: 0.55, blue: 0.20)
}

func mmss(_ t: Double) -> String {
    let s = Int(max(t, 0))
    return String(format: "%02d:%02d", s / 60, s % 60)
}

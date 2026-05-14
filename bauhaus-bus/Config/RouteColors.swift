import SwiftUI

enum RouteColors {
    private static let palette: [String: Color] = [
        "M101": Color(red: 0.00, green: 0.22, blue: 0.65),
        "M102": Color(red: 0.00, green: 0.58, blue: 0.24),
        "M103": Color(red: 0.73, green: 0.20, blue: 0.68),
    ]
    private static let fallback = Color(red: 0.10, green: 0.10, blue: 0.10)

    static func color(for route: String) -> Color {
        palette[route] ?? fallback
    }
}

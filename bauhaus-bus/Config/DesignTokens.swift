import SwiftUI

enum DesignTokens {
    static let background = Color(red: 0.94, green: 0.94, blue: 0.94)
    static let cardSurface = Color.white
    static let primaryText = Color(red: 0.10, green: 0.10, blue: 0.10)
    static let secondaryText = Color(red: 0.50, green: 0.50, blue: 0.50)
    static let bauhausRed = Color(red: 0.84, green: 0.21, blue: 0.16)

    static let cardCornerRadius: CGFloat = 12
    static let arrivalCardCornerRadius: CGFloat = 16
    static let cardPaddingH: CGFloat = 22
    static let cardPaddingV: CGFloat = 16
    static let cardSpacing: CGFloat = 12
    static let arrivalCardSpacing: CGFloat = 30
    static let cardShadow = Color.black.opacity(0.15)
    static let stopHeaderAccentHeight: CGFloat = 3
    static let stopHeaderAccentWidth: CGFloat = 104
    static let stopHeaderWidth: CGFloat = 150
    static let stopHeaderHeight: CGFloat = 110
    static let arrivalCardMaxWidth: CGFloat = 330
    static let arrivalCardMinHeight: CGFloat = 86
    static let routeLabelBaselineLift: CGFloat = 6
}

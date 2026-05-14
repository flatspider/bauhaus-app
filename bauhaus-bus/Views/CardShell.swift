import SwiftUI

struct CardShell<Content: View>: View {
    var cornerRadius = DesignTokens.cardCornerRadius
    @ViewBuilder let content: Content

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(DesignTokens.cardSurface)
                .shadow(color: DesignTokens.cardShadow, radius: 7, x: 0, y: 2)

            content
                .padding(.horizontal, DesignTokens.cardPaddingH)
                .padding(.vertical, DesignTokens.cardPaddingV)
        }
    }
}

import SwiftUI

struct CardShell<Content: View>: View {
    let accentColor: Color
    @ViewBuilder let content: Content

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: DesignTokens.cardCornerRadius, style: .continuous)
                .fill(DesignTokens.cardSurface)
                .overlay(
                    RoundedRectangle(cornerRadius: DesignTokens.cardCornerRadius, style: .continuous)
                        .stroke(DesignTokens.cardBorder, lineWidth: 1)
                )

            GeometryReader { proxy in
                Capsule()
                    .fill(accentColor)
                    .frame(
                        width: proxy.size.width * DesignTokens.accentStripeWidthRatio,
                        height: DesignTokens.accentStripeHeight
                    )
                    .offset(x: DesignTokens.cardPaddingH, y: 0)
            }
            .frame(height: DesignTokens.accentStripeHeight)
            .allowsHitTesting(false)

            content
                .padding(.horizontal, DesignTokens.cardPaddingH)
                .padding(.vertical, DesignTokens.cardPaddingV)
        }
    }
}

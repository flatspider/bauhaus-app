import SwiftUI

struct ArrivalCardRow: View {
    let card: ArrivalCard

    private var routeColor: Color { RouteColors.color(for: card.route) }

    private var displayMinutes: String {
        let raw = card.arrival.minutes
            .replacingOccurrences(of: " minutes", with: "")
            .replacingOccurrences(of: " minute", with: "")
        if raw.range(of: "approaching", options: .caseInsensitive) != nil {
            return "now"
        }
        return raw
    }

    private var isNow: Bool { displayMinutes.lowercased() == "now" }

    private var stopsLabel: (count: String?, suffix: String) {
        let trimmed = card.arrival.stopsAway.trimmingCharacters(in: .whitespaces)
        if trimmed.isEmpty { return (nil, "") }
        let pattern = #/^(\d+)\s+(stop)(s)?(?:\s+away)?$/#.ignoresCase()
        if let match = trimmed.wholeMatch(of: pattern) {
            let s = match.3 ?? ""
            return (String(match.1), "stop\(s)")
        }
        if isNow {
            return (nil, "at stop")
        }
        return (nil, trimmed)
    }

    var body: some View {
        CardShell(accentColor: routeColor) {
            HStack(alignment: .lastTextBaseline, spacing: 10) {
                Text(card.route)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(routeColor)
                    .alignmentGuide(.lastTextBaseline) { d in
                        d[.lastTextBaseline] + DesignTokens.routeLabelBaselineLift
                    }

                Text(displayMinutes)
                    .font(.system(size: 64, weight: .semibold))
                    .foregroundStyle(DesignTokens.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)

                if !isNow {
                    Text("min")
                        .font(.system(size: 20, weight: .regular))
                        .foregroundStyle(DesignTokens.secondaryText)
                }

                Spacer(minLength: 8)

                rightSide
            }
            .padding(.top, DesignTokens.accentStripeHeight + 4)
        }
    }

    @ViewBuilder
    private var rightSide: some View {
        if let count = stopsLabel.count {
            VStack(alignment: .trailing, spacing: 0) {
                Text(count)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(DesignTokens.primaryText)
                Text(stopsLabel.suffix)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(DesignTokens.secondaryText)
            }
            .alignmentGuide(.lastTextBaseline) { d in
                d[.bottom] - DesignTokens.routeLabelBaselineLift
            }
        } else if !stopsLabel.suffix.isEmpty {
            Text(stopsLabel.suffix)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(DesignTokens.secondaryText)
                .alignmentGuide(.lastTextBaseline) { d in
                    d[.lastTextBaseline] + DesignTokens.routeLabelBaselineLift
                }
        }
    }
}

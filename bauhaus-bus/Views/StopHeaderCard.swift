import SwiftUI

struct StopHeaderCard: View {
    let stopName: String
    let stopCode: String
    let onTap: () -> Void

    private var displayTitle: StopTitle {
        StopTitle(raw: stopName.isEmpty ? "Stop \(stopCode)" : stopName)
    }

    var body: some View {
        Button(action: onTap) {
            ZStack {
                RoundedRectangle(cornerRadius: DesignTokens.arrivalCardCornerRadius, style: .continuous)
                    .fill(DesignTokens.cardSurface)
                    .shadow(color: DesignTokens.cardShadow, radius: 7, x: 0, y: 2)

                HStack(spacing: 12) {
                    stopTitle
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(DesignTokens.secondaryText)
                }
                .padding(.leading, 20)
                .padding(.trailing, 14)
                .padding(.top, 24)
                .padding(.bottom, 20)
            }
            .frame(
                width: DesignTokens.stopHeaderWidth,
                height: DesignTokens.stopHeaderHeight
            )
            .overlay(alignment: .topLeading) {
                Capsule()
                    .fill(DesignTokens.bauhausRed)
                    .frame(
                        width: DesignTokens.stopHeaderAccentWidth,
                        height: DesignTokens.stopHeaderAccentHeight
                    )
                    .offset(
                        x: 20,
                        y: -DesignTokens.stopHeaderAccentHeight / 2
                    )
            }
        }
        .buttonStyle(.plain)
    }

    private var stopTitle: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(displayTitle.primary)

            if let secondary = displayTitle.secondary {
                Text("\(Text("&").foregroundStyle(DesignTokens.bauhausRed))\(secondary)")
            }
        }
        .font(.system(size: 21, weight: .bold))
        .lineSpacing(0)
        .foregroundStyle(DesignTokens.primaryText)
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
    }
}

private struct StopTitle {
    let primary: String
    let secondary: String?

    init(raw: String) {
        let formatted = StopNameFormatter.format(raw)
        let parts = formatted.components(separatedBy: " and ")

        primary = parts.first ?? formatted
        secondary = parts.count == 2 ? parts[1] : nil
    }
}

private enum StopNameFormatter {
    private nonisolated static let streetTypeLabels = [
        "AV": "Ave",
        "AVE": "Ave",
        "AVENUE": "Ave",
        "ST": "St",
        "STREET": "St",
        "RD": "Rd",
        "ROAD": "Rd",
        "BLVD": "Blvd",
        "BOULEVARD": "Blvd",
        "DR": "Dr",
        "DRIVE": "Dr",
        "PL": "Pl",
        "PLACE": "Pl",
        "LN": "Ln",
        "LANE": "Ln",
        "PKWY": "Pkwy",
        "PARKWAY": "Pkwy",
        "CT": "Ct",
        "COURT": "Ct",
        "TER": "Ter",
        "TERRACE": "Terrace",
        "HWY": "Hwy",
        "HIGHWAY": "Hwy",
        "SQ": "Sq"
    ]

    private nonisolated static let cardinalLabels = [
        "N": "North",
        "S": "South",
        "E": "East",
        "W": "West"
    ]

    private nonisolated static let uppercaseTokens: Set<String> = ["NB", "SB", "EB", "WB"]

    nonisolated static func format(_ raw: String) -> String {
        raw
            .replacingOccurrences(of: #"\s*/\s*"#, with: " / ", options: .regularExpression)
            .components(separatedBy: " / ")
            .map { formatSegment($0) }
            .joined(separator: " and ")
            .replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private nonisolated static func formatSegment(_ segment: String) -> String {
        let tokens = segment
            .split(whereSeparator: \.isWhitespace)
            .map(String.init)
        var parts: [String] = []
        var index = 0

        while index < tokens.count {
            let token = tokens[index]
            let upper = token.uppercased()
            let nextUpper = index + 1 < tokens.count ? tokens[index + 1].uppercased() : nil

            if let label = cardinalLabels[upper],
               index + 1 < tokens.count,
               Int(tokens[index + 1]) != nil {
                parts.append(label)
                index += 1
                continue
            }

            if Int(token) != nil, let nextUpper {
                if ["AV", "AVE", "AVENUE"].contains(nextUpper) {
                    parts.append(toOrdinal(token))
                    parts.append("Ave")
                    index += 2
                    continue
                }

                if ["ST", "STREET"].contains(nextUpper) {
                    parts.append(toOrdinal(token))
                    parts.append("St")
                    index += 2
                    continue
                }
            }

            parts.append(streetTypeLabels[upper] ?? formatWord(token))
            index += 1
        }

        return parts.joined(separator: " ")
    }

    private nonisolated static func toOrdinal(_ value: String) -> String {
        guard let number = Int(value) else { return value }

        let mod100 = number % 100
        if (11...13).contains(mod100) {
            return "\(number)th"
        }

        switch number % 10 {
        case 1: return "\(number)st"
        case 2: return "\(number)nd"
        case 3: return "\(number)rd"
        default: return "\(number)th"
        }
    }

    private nonisolated static func formatWord(_ token: String) -> String {
        if token.isEmpty { return "" }
        if Int(token) != nil { return token }

        let upper = token.uppercased()
        if uppercaseTokens.contains(upper) { return upper }

        return token.prefix(1).uppercased() + token.dropFirst().lowercased()
    }
}

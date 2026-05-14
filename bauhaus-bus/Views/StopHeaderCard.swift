import SwiftUI

struct StopHeaderCard: View {
    let stopName: String
    let stopCode: String
    let onTap: () -> Void

    private var displayName: String {
        stopName.isEmpty ? "Stop \(stopCode)" : stopName
    }

    var body: some View {
        Button(action: onTap) {
            CardShell {
                HStack(spacing: 12) {
                    Text(displayName)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(DesignTokens.primaryText)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(DesignTokens.secondaryText)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

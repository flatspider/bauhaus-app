import SwiftUI

struct ArrivalCardRow: View {
    let card: ArrivalCard

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text(card.route)
                    .font(.headline)
                Spacer()
                Text(card.arrival.minutes)
                    .font(.headline)
                    .monospacedDigit()
            }
            Text("\(card.direction) · \(card.arrival.stopsAway)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

import SwiftUI

struct StaleIndicator: View {
    let viewModel: StopViewModel

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            content(now: context.date)
        }
    }

    @ViewBuilder
    private func content(now: Date) -> some View {
        if let seconds = viewModel.secondsSinceFetch(at: now) {
            if viewModel.isStale(at: now) {
                Label("Data is \(seconds)s old", systemImage: "exclamationmark.triangle")
                    .font(.caption)
                    .foregroundStyle(.orange)
            } else {
                Text("Updated \(seconds)s ago")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        } else {
            EmptyView()
        }
    }
}

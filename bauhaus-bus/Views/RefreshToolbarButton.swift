import SwiftUI

struct RefreshToolbarButton: View {
    let viewModel: StopViewModel

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            content(now: context.date)
        }
    }

    @ViewBuilder
    private func content(now: Date) -> some View {
        let cooldown = viewModel.refreshCooldownSeconds(at: now)
        Button {
            Task { await viewModel.load() }
        } label: {
            if viewModel.isRefreshing {
                ProgressView()
            } else if cooldown > 0 {
                Text("\(cooldown)s")
                    .monospacedDigit()
            } else {
                Text("Refresh")
            }
        }
        .disabled(!viewModel.canManuallyRefresh(at: now))
    }
}

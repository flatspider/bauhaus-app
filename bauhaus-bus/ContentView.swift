import SwiftUI

struct ContentView: View {
    @State private var viewModel = StopViewModel(stopCode: "402854")

    var body: some View {
        ZStack {
            DesignTokens.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: DesignTokens.cardSpacing) {
                    HStack(alignment: .top, spacing: 12) {
                        StopHeaderCard(
                            stopName: viewModel.stopName,
                            stopCode: viewModel.stopCode,
                            onTap: {}
                        )
                        SettingsGearButton()
                            .padding(.top, 8)
                    }
                    .frame(width: DesignTokens.arrivalCardMaxWidth, alignment: .leading)

                    bodyContent

                    StaleIndicator(viewModel: viewModel)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 4)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 24)
            }
            .refreshable {
                await viewModel.load(force: true)
            }
        }
        .task {
            await viewModel.load()
            await viewModel.autoRefreshLoop()
        }
    }

    @ViewBuilder
    private var bodyContent: some View {
        if viewModel.isLoading && viewModel.arrivalCards.isEmpty {
            Text("Loading…")
                .foregroundStyle(DesignTokens.secondaryText)
                .padding()
        } else if let error = viewModel.errorMessage, viewModel.arrivalCards.isEmpty {
            Text(error)
                .foregroundStyle(.red)
                .padding()
        } else if viewModel.arrivalCards.isEmpty {
            Text("No arrivals.")
                .foregroundStyle(DesignTokens.secondaryText)
                .padding()
        } else {
            VStack(spacing: DesignTokens.arrivalCardSpacing) {
                ForEach(viewModel.arrivalCards) { card in
                    ArrivalCardRow(card: card)
                }
            }
            .padding(.top, 6)
        }
    }
}

private struct SettingsGearButton: View {
    var body: some View {
        Button(action: {}) {
            Image(systemName: "gearshape")
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(DesignTokens.secondaryText)
                .frame(width: 36, height: 36)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ContentView()
}

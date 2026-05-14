import SwiftUI

struct ContentView: View {
    @State private var viewModel = StopViewModel(stopCode: "402854")

    var body: some View {
        NavigationStack {
            List {
                Section {
                    StaleIndicator(viewModel: viewModel)
                }

                if viewModel.isLoading && viewModel.arrivalCards.isEmpty {
                    Text("Loading…")
                } else if let error = viewModel.errorMessage, viewModel.arrivalCards.isEmpty {
                    Text(error).foregroundStyle(.red)
                } else if viewModel.arrivalCards.isEmpty {
                    Text("No arrivals.")
                } else {
                    ForEach(viewModel.arrivalCards) { card in
                        ArrivalCardRow(card: card)
                    }
                }
            }
            .navigationTitle(
                viewModel.stopName.isEmpty
                    ? "Stop \(viewModel.stopCode)"
                    : viewModel.stopName
            )
            .toolbar {
                RefreshToolbarButton(viewModel: viewModel)
            }
            .task {
                await viewModel.load()
                await viewModel.autoRefreshLoop()
            }
        }
    }
}

#Preview {
    ContentView()
}

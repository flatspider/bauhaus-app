import SwiftUI

struct ContentView: View {
    @State private var viewModel = StopViewModel(stopCode: "402854")

    var body: some View {
        NavigationStack {
            List {
                if viewModel.isLoading && viewModel.routes.isEmpty {
                    Text("Loading…")
                } else if let error = viewModel.errorMessage {
                    Text(error).foregroundStyle(.red)
                } else if viewModel.routes.isEmpty {
                    Text("No arrivals.")
                } else {
                    ForEach(viewModel.routes) { route in
                        Section(header: Text("\(route.route) — \(route.direction)")) {
                            ForEach(route.arrivals) { arrival in
                                VStack(alignment: .leading) {
                                    Text("\(arrival.minutes) — \(arrival.stopsAway)")
                                    Text("vehicle \(arrival.vehicleId)")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle(viewModel.stopName.isEmpty ? "Stop \(viewModel.stopCode)" : viewModel.stopName)
            .toolbar {
                Button("Refresh") {
                    Task { await viewModel.load() }
                }
                .disabled(viewModel.isLoading)
            }
            .task {
                await viewModel.load()
            }
        }
    }
}

#Preview {
    ContentView()
}

import Foundation

@Observable
final class StopViewModel {
    var stopCode: String
    var stopName: String = ""
    var routes: [BusRoute] = []
    var isLoading: Bool = false
    var errorMessage: String?

    private let client: BusAPIClient

    init(stopCode: String, client: BusAPIClient = .live) {
        self.stopCode = stopCode
        self.client = client
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await client.fetchArrivals(stopCode: stopCode)
            stopName = response.stopName
            routes = response.routes
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}

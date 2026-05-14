import Foundation

@Observable
final class StopViewModel {
    var stopCode: String
    var stopName: String = ""
    private(set) var routes: [BusRoute] = []
    var isLoading: Bool = false
    var isRefreshing: Bool = false
    var errorMessage: String?
    private(set) var lastFetchAt: Date?

    private var lastRequestAt: Date?
    private let client: BusAPIClient

    init(stopCode: String, client: BusAPIClient = .live) {
        self.stopCode = stopCode
        self.client = client
    }

    var arrivalCards: [ArrivalCard] {
        deriveArrivalCards(routes: routes)
    }

    func load(force: Bool = false) async {
        let now = Date()
        if !force,
           let last = lastRequestAt,
           now.timeIntervalSince(last) < RefreshPolicy.minRequestGap {
            return
        }
        lastRequestAt = now

        if routes.isEmpty {
            isLoading = true
        } else {
            isRefreshing = true
        }

        do {
            let response = try await client.fetchArrivals(stopCode: stopCode)
            stopName = response.stopName
            routes = response.routes
            lastFetchAt = Date()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
        isRefreshing = false
    }

    func autoRefreshLoop() async {
        while !Task.isCancelled {
            try? await Task.sleep(for: .seconds(RefreshPolicy.autoRefreshInterval))
            if Task.isCancelled { break }
            await load()
        }
    }

    func isStale(at now: Date) -> Bool {
        guard let last = lastFetchAt else { return false }
        return now.timeIntervalSince(last) > RefreshPolicy.staleThreshold
    }

    func secondsSinceFetch(at now: Date) -> Int? {
        guard let last = lastFetchAt else { return nil }
        return Int(now.timeIntervalSince(last))
    }

    func refreshCooldownSeconds(at now: Date) -> Int {
        guard let last = lastRequestAt else { return 0 }
        let remaining = RefreshPolicy.minRequestGap - now.timeIntervalSince(last)
        return max(0, Int(ceil(remaining)))
    }

    func canManuallyRefresh(at now: Date) -> Bool {
        !isLoading && !isRefreshing && refreshCooldownSeconds(at: now) == 0
    }
}

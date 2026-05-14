import Foundation

enum BusAPIError: LocalizedError {
    case badURL
    case badStatus(Int)
    case decoding(Error)
    case transport(Error)

    var errorDescription: String? {
        switch self {
        case .badURL: return "Invalid URL"
        case .badStatus(let code): return "Server returned HTTP \(code)"
        case .decoding(let error): return "Could not parse response: \(error.localizedDescription)"
        case .transport(let error): return "Network error: \(error.localizedDescription)"
        }
    }
}

struct BusAPIClient {
    let baseURL: URL

    static let live = BusAPIClient(baseURL: URL(string: "https://www.bauhausbus.com")!)

    func fetchArrivals(stopCode: String) async throws -> StopResponse {
        guard var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false) else {
            throw BusAPIError.badURL
        }
        components.path = "/api/bustime"
        components.queryItems = [URLQueryItem(name: "q", value: stopCode)]
        guard let url = components.url else { throw BusAPIError.badURL }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(from: url)
        } catch {
            throw BusAPIError.transport(error)
        }

        if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
            throw BusAPIError.badStatus(http.statusCode)
        }

        do {
            return try JSONDecoder().decode(StopResponse.self, from: data)
        } catch {
            throw BusAPIError.decoding(error)
        }
    }
}

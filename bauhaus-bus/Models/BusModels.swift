import Foundation

struct BusArrival: Decodable, Identifiable {
    let minutes: String
    let minutesNum: Double
    let stopsAway: String
    let vehicleId: String

    var id: String { "\(vehicleId)-\(minutes)" }
}

struct BusRoute: Decodable, Identifiable {
    let route: String
    let direction: String
    let arrivals: [BusArrival]

    var id: String { "\(route)|\(direction)" }
}

struct StopResponse: Decodable {
    let stopName: String
    let routes: [BusRoute]
}

import Foundation

struct ArrivalCard: Identifiable {
    let id: String
    let route: String
    let direction: String
    let arrival: BusArrival
    let minutesNum: Double
}

func deriveArrivalCards(routes: [BusRoute], maxPerRoute: Int = 2) -> [ArrivalCard] {
    var flattened: [ArrivalCard] = []

    for routeEntry in routes {
        for (index, arrival) in routeEntry.arrivals.enumerated() {
            let hasKnownMinutes = arrival.minutesNum.isFinite && arrival.minutesNum >= 0
            let isUnknown = arrival.minutes
                .trimmingCharacters(in: .whitespaces)
                .lowercased() == "unknown"
            guard hasKnownMinutes, !isUnknown else { continue }

            let trimmedVehicle = arrival.vehicleId.trimmingCharacters(in: .whitespaces)
            let stableId = trimmedVehicle.isEmpty
                ? "\(routeEntry.route)|\(routeEntry.direction)|\(arrival.minutesNum)|\(index)"
                : "\(routeEntry.route)|\(trimmedVehicle)"

            flattened.append(
                ArrivalCard(
                    id: stableId,
                    route: routeEntry.route,
                    direction: routeEntry.direction,
                    arrival: arrival,
                    minutesNum: arrival.minutesNum
                )
            )
        }
    }

    flattened.sort { a, b in
        if a.minutesNum != b.minutesNum { return a.minutesNum < b.minutesNum }
        if a.route != b.route { return a.route < b.route }
        return a.id < b.id
    }

    var routeCounts: [String: Int] = [:]
    var limited: [ArrivalCard] = []
    for card in flattened {
        let count = routeCounts[card.route, default: 0]
        if count >= maxPerRoute { continue }
        routeCounts[card.route] = count + 1
        limited.append(card)
    }
    return limited
}

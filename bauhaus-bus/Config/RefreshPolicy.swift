import Foundation

enum RefreshPolicy {
    static let autoRefreshInterval: TimeInterval = 30
    static let minRequestGap: TimeInterval = 15
    static let staleThreshold: TimeInterval = 70
}

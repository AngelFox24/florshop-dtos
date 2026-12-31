import Foundation

public enum ErrorCategory: String, Codable, Sendable, CaseIterable {
    case business = "BE"
    case network = "NE"
    case auth = "AE"
    case system = "SE"
}

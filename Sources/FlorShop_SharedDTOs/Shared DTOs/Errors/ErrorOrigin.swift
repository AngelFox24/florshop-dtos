import Foundation

public enum ErrorOrigin: String, Codable, Sendable, CaseIterable {
    case server = "S"
    case client = "C"
}

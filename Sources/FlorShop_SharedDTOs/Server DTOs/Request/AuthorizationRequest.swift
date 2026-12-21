import Foundation

public struct AuthorizationRequest: Codable, Sendable {
    public let employeeCic: String
    public let subsidiaryCic: String

    public init(employeeCic: String, subsidiaryCic: String) {
        self.employeeCic = employeeCic
        self.subsidiaryCic = subsidiaryCic
    }
}

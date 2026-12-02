import Foundation

public struct AuthorizationRequest: Codable, Sendable {
    public let userCic: String
    public let subsidiaryCic: String

    public init(userCic: String, subsidiaryCic: String) {
        self.userCic = userCic
        self.subsidiaryCic = subsidiaryCic
    }
}

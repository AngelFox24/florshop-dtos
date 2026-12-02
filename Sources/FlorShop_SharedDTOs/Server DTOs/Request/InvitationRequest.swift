public struct InvitationRequest: Sendable, Codable {
    public let email: String
    public let roleCic: String

    public init(email: String, roleCic: String) {
        self.email = email
        self.roleCic = roleCic
    }
}
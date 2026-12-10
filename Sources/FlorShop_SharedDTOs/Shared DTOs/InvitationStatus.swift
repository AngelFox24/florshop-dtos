public enum InvitationStatus: String, Sendable, Codable {
    case pending
    case accepted
    case rejected
    case expired
    case revoked
}

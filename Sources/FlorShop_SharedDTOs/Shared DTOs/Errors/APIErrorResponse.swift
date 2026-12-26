import Foundation

public struct APIErrorResponse: Codable, Sendable, Equatable {
    /// "AE" | "BE" (primitivo, no enum cerrado)
    public let type: String
    /// Primitivo, no enum cerrado
    public let code: Int
    /// Técnico, para logs
    public let message: String?
    public let requestId: String?

    public init(
        type: String,
        code: Int,
        message: String? = nil,
        requestId: String? = nil
    ) {
        self.type = type
        self.code = code
        self.message = message
        self.requestId = requestId
    }
}

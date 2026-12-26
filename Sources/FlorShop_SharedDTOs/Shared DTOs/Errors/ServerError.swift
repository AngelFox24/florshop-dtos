import Foundation

public enum ServerError: Sendable, Equatable {
    case auth(ServerAuthErrorCode)
    case business(ServerBusinessErrorCode)
    case unknown(APIErrorResponse)
}

public extension APIErrorResponse {
    /// Castea el sobre del servidor al error tipado correspondiente.
    /// Un tipo/código desconocido o `999` se resuelve como `.unknown(self)` conservando los primitivos.
    func asServerError() -> ServerError {
        switch type {
        case ErrorCategory.auth.rawValue:
            if let decodedCode = ServerAuthErrorCode(rawValue: code), decodedCode != .unknown {
                return .auth(decodedCode)
            }
        case ErrorCategory.business.rawValue:
            if let decodedCode = ServerBusinessErrorCode(rawValue: code), decodedCode != .unknown {
                return .business(decodedCode)
            }
        default:
            break
        }
        return .unknown(self)
    }
}

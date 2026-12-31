import Foundation

/// Códigos de error de autenticación/autorización emitidos por el servidor (tipo `AE`).
/// Los números son inmutables: nunca se renumera ni se reutiliza un código.
/// `unknown = 999` queda reservado como fallback de decodificación/cliente; el backend nunca lo emite.
public enum ServerAuthErrorCode: Int, Error, Sendable, Equatable, Hashable, CaseIterable {
    case baseTokenMissing = 1
    case baseTokenExpired = 2
    case baseTokenInvalid = 3
    case scopedTokenMissing = 4
    case scopedTokenExpired = 5
    case scopedTokenInvalid = 6
    case internalServiceTokenMissing = 7
    case internalServiceTokenExpired = 8
    case internalServiceTokenInvalid = 9
    case refreshTokenInvalid = 10
    case refreshTokenExpired = 11
    case refreshTokenRevoked = 12
    case authorizationCodeNotFound = 13
    case authorizationCodeExpired = 14
    case authorizationCodeAlreadyExchanged = 15
    case exchangeCodeNotFound = 16
    case exchangeCodeExpired = 17
    case exchangeCodeNotExchanged = 18
    case exchangeCodeAlreadyUsed = 19
    case unsupportedAuthProvider = 20
    case invalidGoogleToken = 21
    case userIdentityNotFound = 22
    case invalidServiceCredentials = 23
    case permissionDenied = 24
    case scopedTokenCompanyMismatch = 25
    case unknown = 999

    public init(rawCode: Int) {
        self = Self(rawValue: rawCode) ?? .unknown
    }
}

import Foundation

/// Códigos de error de negocio emitidos por el servidor (tipo `BE`).
/// Los números son inmutables: nunca se renumera ni se reutiliza un código.
/// `unknown = 999` queda reservado como fallback de decodificación/cliente; el backend nunca lo emite.
public enum ServerBusinessErrorCode: Int, Sendable, Equatable, Hashable, CaseIterable {
    case invalidRequest = 1
    case invalidAmount = 2
    case employeeNotFound = 3
    case employeeNameRequired = 4
    case employeeIdentityAlreadyLinked = 5
    case employeeNameAlreadyExists = 6
    case employeeSubsidiaryNotFound = 7
    case employeeAlreadyInSubsidiary = 8
    case employeeEmailMissing = 9
    case employeeLimitReached = 10
    case roleNotFound = 11
    case roleNameRequired = 12
    case roleOwnerReserved = 13
    case systemRoleNotEditable = 14
    case companyNotFound = 15
    case companyNameAlreadyExists = 16
    case companyNameRequired = 17
    case companyRucRequired = 18
    case subsidiaryNotFound = 19
    case subsidiaryNameAlreadyExists = 20
    case subsidiaryNameRequired = 21
    case subsidiaryUnchanged = 22
    case subsidiaryLimitReached = 23
    case invitationNotFound = 24
    case invitationNotPending = 25
    case invitationExpired = 26
    case invitationEmailMismatch = 27
    case invitationAlreadyPending = 28
    case invitationAlreadyAccepted = 29
    case productNotFound = 30
    case productNameRequired = 31
    case productNameAlreadyExists = 32
    case productBarcodeAlreadyExists = 33
    case productSubsidiaryNotFound = 34
    case productLimitReached = 35
    case customerNotFound = 36
    case customerNameAlreadyExists = 37
    case customerLimitReached = 38
    case saleCartEmpty = 39
    case saleTotalMismatch = 40
    case outOfStock = 41
    case saleAlreadyExists = 42
    case saleDetailAlreadyExists = 43
    case planNotFound = 44
    case planNameAlreadyExists = 45
    case planFeatureInvalid = 46
    case planNotAvailable = 47
    case planNotFounder = 48
    case planUpgradeNotAllowed = 49
    case planDowngradeNotAllowed = 50
    case founderPlanAlreadyUsed = 51
    case subscriptionNotFound = 52
    case subscriptionRenewalNotAllowed = 53
    case paymentNotFound = 54
    case paymentOrderAlreadyExists = 55
    case paymentOrderMalformed = 56
    case paymentDataMismatch = 57
    case paymentNotPending = 58
    case paymentAlreadyPaid = 59
    case appConfigNotFound = 60
    case unsupportedPlatform = 61
    case unknown = 999

    public init(rawCode: Int) {
        self = Self(rawValue: rawCode) ?? .unknown
    }
}

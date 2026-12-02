import Foundation

public struct EmployeeSubsidiaryClientDTO: Sendable, Codable {
    public let roleCic: String?
    public let active: Bool
    public let subsidiaryCic: String
    public let employeeCic: String
    public let createdAt: Date
    public let updatedAt: Date

    public init(
        roleCic: String?,
        active: Bool,
        subsidiaryCic: String,
        employeeCic: String,
        createdAt: Date,
        updatedAt: Date
    ) {
        self.roleCic = roleCic
        self.active = active
        self.subsidiaryCic = subsidiaryCic
        self.employeeCic = employeeCic
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
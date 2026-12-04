import Foundation

public struct EmployeeSubsidiaryClientDTO: Sendable, Codable {
    public let roleCic: String?
    public let isActive: Bool
    public let subsidiaryCic: String
    public let employeeCic: String
    public let createdAt: Date
    public let updatedAt: Date

    public init(
        roleCic: String?,
        isActive: Bool,
        subsidiaryCic: String,
        employeeCic: String,
        createdAt: Date,
        updatedAt: Date
    ) {
        self.roleCic = roleCic
        self.isActive = isActive
        self.subsidiaryCic = subsidiaryCic
        self.employeeCic = employeeCic
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}

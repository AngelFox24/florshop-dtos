import Foundation

public struct InvitationClientDTO: Sendable, Codable {
    public let invitationCic: String
    public let email: String
    public let invitedByEmployee: EmployeeClientDTO
    public let subsidiary: SubsidiaryClientDTO
    public let role: RoleClientDTO
    public let expiredAt: Date
    
    public init(
        invitationCic: String,
        email: String,
        invitedByEmployee: EmployeeClientDTO,
        subsidiary: SubsidiaryClientDTO,
        role: RoleClientDTO,
        expiredAt: Date
    ) {
        self.invitationCic = invitationCic
        self.email = email
        self.invitedByEmployee = invitedByEmployee
        self.subsidiary = subsidiary
        self.role = role
        self.expiredAt = expiredAt
    }
}

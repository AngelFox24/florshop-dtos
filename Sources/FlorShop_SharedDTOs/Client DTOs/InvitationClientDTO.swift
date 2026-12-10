import Foundation

public struct InvitationClientDTO: Sendable, Codable {
    public let invitationCic: String
    public let invitedByEmployee: EmployeeClientDTO
    public let subsidiary: SubsidiaryClientDTO
    public let role: RoleClientDTO
    public let expiredAt: Date
    
    public init(
        invitationCic: String,
        invitedByEmployee: EmployeeClientDTO,
        subsidiary: SubsidiaryClientDTO,
        role: RoleClientDTO,
        expiredAt: Date
    ) {
        self.invitationCic = invitationCic
        self.invitedByEmployee = invitedByEmployee
        self.subsidiary = subsidiary
        self.role = role
        self.expiredAt = expiredAt
    }
}

import Foundation

public struct CreateRoleRequest: Codable, Sendable {
    public let roleCic: String?
    public let roleName: String
    public let permissions: [PermissionKey]
    public let isActive: Bool?

    public init(
        roleCic: String?,
        roleName: String,
        permissions: [PermissionKey],
        isActive: Bool? = nil
    ) {
        self.roleCic = roleCic
        self.roleName = roleName
        self.permissions = permissions
        self.isActive = isActive
    }
}

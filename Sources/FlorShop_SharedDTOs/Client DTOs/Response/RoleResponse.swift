import Foundation

public struct RoleResponse: Codable, Sendable {
    public let roleCic: String
    public let roleName: String
    public let isSystemRole: Bool
    public let isActive: Bool
    public let permissions: [PermissionKey]

    public init(
        roleCic: String,
        roleName: String,
        isSystemRole: Bool,
        isActive: Bool,
        permissions: [PermissionKey]
    ) {
        self.roleCic = roleCic
        self.roleName = roleName
        self.isSystemRole = isSystemRole
        self.isActive = isActive
        self.permissions = permissions
    }
}

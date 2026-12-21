import Foundation

public struct RoleClientDTO: Sendable, Codable, Equatable, Hashable {
    public let roleCic: String
    public let roleName: String
    public let isSystemRole: Bool
    public let isActive: Bool
    public let permissions: [PermissionClientDTO]
    
    public init(
        roleCic: String,
        roleName: String,
        isSystemRole: Bool,
        isActive: Bool,
        permissions: [PermissionClientDTO]
    ) {
        self.roleCic = roleCic
        self.roleName = roleName
        self.isSystemRole = isSystemRole
        self.isActive = isActive
        self.permissions = permissions
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(roleCic)
    }
}

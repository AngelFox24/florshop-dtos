import Foundation

public struct PermissionClientDTO: Sendable, Codable, Equatable, Hashable {
    public let permissionCic: String
    public let name: String
    public let key: PermissionKey
    
    public init(
        permissionCic: String,
        name: String,
        key: PermissionKey
    ) {
        self.permissionCic = permissionCic
        self.name = name
        self.key = key
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(permissionCic)
    }
}

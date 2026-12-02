import Foundation

public struct AuthorizationResponse: Codable, Sendable {
    public let permissions: [PermissionKey]

    public init(permissions: [PermissionKey]) {
        self.permissions = permissions
    }

    public func has(_ permission: PermissionKey) -> Bool {
        permissions.contains(permission)
    }
}

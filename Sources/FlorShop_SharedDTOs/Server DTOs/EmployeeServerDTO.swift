import Foundation

public struct EmployeeServerDTO: Sendable, Codable {
    public let employeeCic: String?
    public let name: String
    public let lastName: String
    public let phoneNumber: String?
    public let roleCic: String
    public let isActive: Bool
    public let imageUrl: String?

    public init(
        employeeCic: String?,
        name: String,
        lastName: String,
        phoneNumber: String?,
        roleCic: String,
        isActive: Bool,
        imageUrl: String?
    ) {
        self.employeeCic = employeeCic
        self.name = name
        self.lastName = lastName
        self.phoneNumber = phoneNumber
        self.roleCic = roleCic
        self.isActive = isActive
        self.imageUrl = imageUrl
    }
}

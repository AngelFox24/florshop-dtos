import Foundation

public struct EmployeeServerDTO: Sendable, Codable {
    public let employeeCic: String?
    public let name: String
    public let lastName: String?
    public let email: String
    public let phoneNumber: String?
    public let roleCic: String
    public let active: Bool
    public let imageUrl: String?

    public init(
        employeeCic: String?,
        name: String,
        lastName: String?,
        email: String,
        phoneNumber: String?,
        roleCic: String,
        active: Bool,
        imageUrl: String?
    ) {
        self.employeeCic = employeeCic
        self.name = name
        self.lastName = lastName
        self.email = email
        self.phoneNumber = phoneNumber
        self.roleCic = roleCic
        self.active = active
        self.imageUrl = imageUrl
    }
}
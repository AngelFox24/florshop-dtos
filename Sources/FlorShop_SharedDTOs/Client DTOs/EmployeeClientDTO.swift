import Foundation

public struct EmployeeClientDTO: Sendable, Codable {
    public let employeeCic: String
    public let name: String
    public let lastName: String
    public let phoneNumber: String?
    public let imageUrl: String?
    public let createdAt: Date
    public let updatedAt: Date
    
    public init(
        employeeCic: String,
        name: String,
        lastName: String,
        phoneNumber: String?,
        imageUrl: String?,
        createdAt: Date,
        updatedAt: Date
    ) {
        self.employeeCic = employeeCic
        self.name = name
        self.lastName = lastName
        self.phoneNumber = phoneNumber
        self.imageUrl = imageUrl
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}

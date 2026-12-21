public struct UpdateEmployeeSubsidiaryRequest: Sendable, Codable {
    public let employeeCic: String
    public let roleCic: String
    public let isActive: Bool

    public init(
        employeeCic: String,
        roleCic: String,
        isActive: Bool
    ) {
        self.employeeCic = employeeCic
        self.roleCic = roleCic
        self.isActive = isActive
    }
}

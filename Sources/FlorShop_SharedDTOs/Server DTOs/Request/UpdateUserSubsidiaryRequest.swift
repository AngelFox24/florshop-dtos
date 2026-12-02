public struct UpdateUserSubsidiaryRequest: Sendable, Codable {
    public let employeeCic: String
    public let roleCic: String
    public let status: SubsidiaryUserStatus

    public init(employeeCic: String, roleCic: String, status: SubsidiaryUserStatus) {
        self.employeeCic = employeeCic
        self.roleCic = roleCic
        self.status = status
    }
}
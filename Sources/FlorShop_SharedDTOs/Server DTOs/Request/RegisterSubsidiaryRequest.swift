public struct RegisterSubsidiaryRequest: Sendable, Codable {
    public let subsidiary: SubsidiaryServerDTO
    public let roleCic: String?

    public init(subsidiary: SubsidiaryServerDTO, roleCic: String? = nil) {
        self.subsidiary = subsidiary
        self.roleCic = roleCic
    }
}
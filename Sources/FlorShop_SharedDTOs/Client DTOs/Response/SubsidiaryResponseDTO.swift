public struct SubsidiaryResponseDTO: Sendable, Codable {
    public let subsidiary_cic: String
    public let name: String
    public let role_cic: String

    public init(subsidiary_cic: String, name: String, role_cic: String) {
        self.subsidiary_cic = subsidiary_cic
        self.name = name
        self.role_cic = role_cic
    }
}
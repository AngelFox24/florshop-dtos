public struct SubsidiaryResponseDTO: Sendable, Codable, Equatable, Hashable, Identifiable {
    public let subsidiary_cic: String
    public let name: String
    public let role_cic: String

    public init(subsidiary_cic: String, name: String, role_cic: String) {
        self.subsidiary_cic = subsidiary_cic
        self.name = name
        self.role_cic = role_cic
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(subsidiary_cic)
    }
    
    public var id: String { subsidiary_cic }
}

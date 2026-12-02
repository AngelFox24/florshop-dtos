public struct RegisterCompanyRequest: Sendable, Codable {
    public let company: CompanyServerDTO
    public let subsidiary: SubsidiaryServerDTO

    public init(company: CompanyServerDTO, subsidiary: SubsidiaryServerDTO) {
        self.company = company
        self.subsidiary = subsidiary
    }
}
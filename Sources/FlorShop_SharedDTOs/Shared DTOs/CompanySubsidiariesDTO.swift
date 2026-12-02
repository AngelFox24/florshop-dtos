import Foundation

public struct CompanySubsidiariesDTO: Sendable, Codable {
    public let company: CompanyClientDTO
    public let subsidiaries: [SubsidiaryClientDTO]

    public init(
        company: CompanyClientDTO,
        subsidiaries: [SubsidiaryClientDTO]
    ) {
        self.company = company
        self.subsidiaries = subsidiaries
    }
}

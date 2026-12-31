import Foundation

public struct CompanyServerDTO: Sendable, Codable {
    public let companyName: String
    public let ruc: String
    public let imageUrl: String?
    
    public init(
        companyName: String,
        ruc: String,
        imageUrl: String?
    ) {
        self.companyName = companyName
        self.ruc = ruc
        self.imageUrl = imageUrl
    }
}

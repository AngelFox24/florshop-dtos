public struct ExchangeCodeResponse: Sendable, Codable {
    public let exchangeCode: String
    public let baseToken: String?
    
    public init(
        exchangeCode: String,
        baseToken: String?
    ) {
        self.exchangeCode = exchangeCode
        self.baseToken = baseToken
    }
}

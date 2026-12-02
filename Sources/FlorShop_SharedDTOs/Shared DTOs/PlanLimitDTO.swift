public enum PlanFeatureKey: String, Codable, Hashable, Sendable {
    case maxProducts = "max_products"
    case maxCustomers = "max_customers"
    case maxEmployees = "max_employees"
    case maxSubsidiaries = "max_subsidiaries"
    case maxFounders = "max_founders"
}

public struct PlanLimitDTO: Codable, Sendable {
    public let key: PlanFeatureKey
    public let label: String
    public let isWebVisible: Bool
    public let valueInt: Int?
    public let valueString: String?
    public let valueBool: Bool?
    
    public init(
        key: PlanFeatureKey,
        label: String,
        isWebVisible: Bool,
        valueInt: Int?,
        valueString: String?,
        valueBool: Bool?
    ) {
        self.key = key
        self.label = label
        self.isWebVisible = isWebVisible
        self.valueInt = valueInt
        self.valueString = valueString
        self.valueBool = valueBool
    }
}

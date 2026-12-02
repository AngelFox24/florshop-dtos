import Foundation

public enum PermissionKey: String, Codable, Sendable, CaseIterable {
    case sellProducts = "sell_products"
    case addEmployees = "add_employees"
    case editEmployees = "edit_employees"
    case deleteEmployees = "delete_employees"
    case editCompany = "edit_company"
    case manageSubsidiaries = "manage_subsidiaries"
    case manageProducts = "manage_products"
    case manageCustomers = "manage_customers"
    case collectCustomerDebts = "collect_customer_debts"
    case manageRoles = "manage_roles"
    case manageBilling = "manage_billing"
}

import Foundation

// MARK: - PhoneValidator
struct PhoneValidator {

    /// Validates Chinese mainland phone numbers (1 followed by 10 digits)
    static func isValid(_ phone: String) -> Bool {
        let pattern = "^1[3-9]\\d{9}$"
        return NSPredicate(format: "SELF MATCHES %@", pattern).evaluate(with: phone)
    }

    /// Format phone for display: 138 **** 5678
    static func masked(_ phone: String) -> String {
        guard phone.count == 11 else { return phone }
        let prefix = phone.prefix(3)
        let suffix = phone.suffix(4)
        return "\(prefix) **** \(suffix)"
    }
}

import Foundation

// MARK: - TokenManager
final class TokenManager {

    static let shared = TokenManager()

    private let tokenKey    = "user_token"
    private let userIdKey   = "user_id"
    private let phoneKey    = "user_phone"

    private init() {}

    var token: String? {
        get { UserDefaults.standard.string(forKey: tokenKey) }
        set { UserDefaults.standard.set(newValue, forKey: tokenKey) }
    }

    var userId: String? {
        get { UserDefaults.standard.string(forKey: userIdKey) }
        set { UserDefaults.standard.set(newValue, forKey: userIdKey) }
    }

    var phone: String? {
        get { UserDefaults.standard.string(forKey: phoneKey) }
        set { UserDefaults.standard.set(newValue, forKey: phoneKey) }
    }

    var isLoggedIn: Bool {
        return token != nil && !token!.isEmpty
    }

    func save(userData: UserData) {
        token  = userData.token
        userId = userData.userId
        phone  = userData.phone
    }

    func clear() {
        token  = nil
        userId = nil
        phone  = nil
    }
}

import Foundation

// MARK: - Login Request
struct LoginRequest: Codable {
    let phone: String
    let code: String
}

// MARK: - Login Response
struct LoginResponse: Codable {
    let code: Int
    let message: String
    let data: UserData?
}

// MARK: - User Data
struct UserData: Codable {
    let userId: String
    let phone: String
    let token: String
    let nickname: String?
    let avatar: String?

    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case phone
        case token
        case nickname
        case avatar
    }
}

// MARK: - SMS Request
struct SMSRequest: Codable {
    let phone: String
}

// MARK: - SMS Response
struct SMSResponse: Codable {
    let code: Int
    let message: String
}

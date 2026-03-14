import Foundation

// MARK: - Network Error
enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case networkError(Error)
    case timeout

    var errorDescription: String? {
        switch self {
        case .invalidURL:        return "无效的请求地址"
        case .noData:            return "服务器未返回数据"
        case .decodingError:     return "数据解析失败"
        case .serverError(let code): return "服务器错误: \(code)"
        case .networkError(let e):   return "网络错误: \(e.localizedDescription)"
        case .timeout:           return "请求超时，请重试"
        }
    }
}

// MARK: - API Endpoints
enum APIEndpoint {
    static let baseURL = "https://api.example.com/v1"

    static let sendSMS  = "\(baseURL)/auth/sms"
    static let login    = "\(baseURL)/auth/login"
    static let userInfo = "\(baseURL)/user/info"
}

// MARK: - NetworkManager
final class NetworkManager {

    static let shared = NetworkManager()

    private let session: URLSession

    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest  = 30
        config.timeoutIntervalForResource = 60
        self.session = URLSession(configuration: config)
    }

    // MARK: - Send SMS Verification Code
    func sendSMSCode(phone: String, completion: @escaping (Result<SMSResponse, NetworkError>) -> Void) {
        guard let url = URL(string: APIEndpoint.sendSMS) else {
            completion(.failure(.invalidURL))
            return
        }

        let body = SMSRequest(phone: phone)
        post(url: url, body: body, completion: completion)
    }

    // MARK: - Login with Phone + Code
    func login(phone: String, code: String, completion: @escaping (Result<LoginResponse, NetworkError>) -> Void) {
        guard let url = URL(string: APIEndpoint.login) else {
            completion(.failure(.invalidURL))
            return
        }

        let body = LoginRequest(phone: phone, code: code)
        post(url: url, body: body, completion: completion)
    }

    // MARK: - Generic POST
    private func post<T: Codable, R: Codable>(
        url: URL,
        body: T,
        completion: @escaping (Result<R, NetworkError>) -> Void
    ) {
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        // Add auth token if available
        if let token = TokenManager.shared.token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        do {
            request.httpBody = try JSONEncoder().encode(body)
        } catch {
            completion(.failure(.decodingError))
            return
        }

        session.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                if let error = error as? URLError, error.code == .timedOut {
                    completion(.failure(.timeout))
                    return
                }

                if let error = error {
                    completion(.failure(.networkError(error)))
                    return
                }

                if let httpResponse = response as? HTTPURLResponse,
                   !(200...299).contains(httpResponse.statusCode) {
                    completion(.failure(.serverError(httpResponse.statusCode)))
                    return
                }

                guard let data = data else {
                    completion(.failure(.noData))
                    return
                }

                do {
                    let result = try JSONDecoder().decode(R.self, from: data)
                    completion(.success(result))
                } catch {
                    completion(.failure(.decodingError))
                }
            }
        }.resume()
    }
}

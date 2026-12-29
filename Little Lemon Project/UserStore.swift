import SwiftUI
import Combine

struct UserProfile: Codable, Equatable {
    var firstName = ""
    var lastName = ""
    var email = ""
    var phone = ""
    var avatarData: Data?
    var orderStatuses = true
    var passwordChanges = true
    var specialOffers = true
    var newsletter = true
}

enum Validator {
    static func isValidEmail(_ email: String) -> Bool {
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    /// Il telefono è facoltativo; se compilato deve contenere almeno 7 cifre.
    static func isValidPhone(_ phone: String) -> Bool {
        if phone.isEmpty { return true }
        let allowed = CharacterSet(charactersIn: "0123456789 ()+-")
        guard phone.unicodeScalars.allSatisfy({ allowed.contains($0) }) else { return false }
        return phone.filter { $0.isNumber }.count >= 7
    }
}

/// Salva il profilo in UserDefaults.
final class UserStore: ObservableObject {
    @Published private(set) var profile = UserProfile()
    @Published private(set) var isLoggedIn = false

    private let profileKey = "userProfile"
    private let loginKey = "isLoggedIn"

    init() {
        if let data = UserDefaults.standard.data(forKey: profileKey),
           let saved = try? JSONDecoder().decode(UserProfile.self, from: data) {
            profile = saved
        }
        isLoggedIn = UserDefaults.standard.bool(forKey: loginKey)
    }

    func register(name: String, email: String) {
        var newProfile = UserProfile()
        newProfile.firstName = name
        newProfile.email = email
        save(newProfile)
        isLoggedIn = true
        UserDefaults.standard.set(true, forKey: loginKey)
    }

    func save(_ newProfile: UserProfile) {
        profile = newProfile
        if let data = try? JSONEncoder().encode(newProfile) {
            UserDefaults.standard.set(data, forKey: profileKey)
        }
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: profileKey)
        UserDefaults.standard.removeObject(forKey: loginKey)
        profile = UserProfile()
        isLoggedIn = false
    }
}

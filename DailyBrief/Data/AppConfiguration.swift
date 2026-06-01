import Foundation

enum AppConfigurationError: LocalizedError {
    case missingValue(String)
    case invalidURL(String)
    case placeholderValue(String)

    var errorDescription: String? {
        switch self {
        case .missingValue(let key):
            return "Missing \(key). Add it to Config/Local.xcconfig."
        case .invalidURL(let key):
            return "\(key) is not a valid URL."
        case .placeholderValue(let key):
            return "\(key) still contains a placeholder value."
        }
    }
}

struct AppConfiguration {
    var supabaseURL: URL
    var supabaseKey: String
    var userID: String

    static func load(bundle: Bundle = .main) throws -> AppConfiguration {
        let urlString = try requiredValue("SUPABASE_URL", bundle: bundle)
        let key = try requiredValue("SUPABASE_KEY", bundle: bundle)
        let userID = try requiredValue("DAILYBRIEF_USER_ID", bundle: bundle)

        guard !urlString.contains("YOUR-PROJECT") else {
            throw AppConfigurationError.placeholderValue("SUPABASE_URL")
        }
        guard !key.contains("YOUR_SUPABASE") else {
            throw AppConfigurationError.placeholderValue("SUPABASE_KEY")
        }
        guard let supabaseURL = URL(string: normalizeXcconfigURL(urlString)) else {
            throw AppConfigurationError.invalidURL("SUPABASE_URL")
        }

        return AppConfiguration(
            supabaseURL: supabaseURL,
            supabaseKey: key,
            userID: userID
        )
    }

    private static func requiredValue(_ key: String, bundle: Bundle) throws -> String {
        guard let raw = bundle.object(forInfoDictionaryKey: key) as? String else {
            throw AppConfigurationError.missingValue(key)
        }
        let value = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty, !value.contains("$(") else {
            throw AppConfigurationError.missingValue(key)
        }
        return value
    }

    private static func normalizeXcconfigURL(_ value: String) -> String {
        value.replacingOccurrences(of: ":/$()/", with: "://")
    }
}

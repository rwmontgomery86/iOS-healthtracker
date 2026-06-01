import Foundation
import Supabase

enum AppPhase: Equatable {
    case starting
    case ready
    case failed(String)
}

@MainActor
final class AppModel: ObservableObject {
    @Published private(set) var phase: AppPhase = .starting
    @Published private(set) var userID: String = ""

    private(set) var configuration: AppConfiguration?
    private(set) var client: SupabaseClient?
    private(set) var checkInRepository: SupabaseDailyCheckInRepository?

    private var didStart = false

    func start() async {
        guard !didStart else {
            return
        }
        didStart = true

        do {
            let configuration = try AppConfiguration.load()
            let client = SupabaseClient(
                supabaseURL: configuration.supabaseURL,
                supabaseKey: configuration.supabaseKey
            )
            self.configuration = configuration
            self.client = client
            self.checkInRepository = SupabaseDailyCheckInRepository(client: client)
            self.userID = configuration.userID
            self.phase = .ready
        } catch {
            phase = .failed(error.localizedDescription)
        }
    }
}

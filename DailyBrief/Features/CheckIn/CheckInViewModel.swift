import Foundation

@MainActor
final class CheckInViewModel: ObservableObject {
    @Published var draft: DailyCheckIn = .empty()
    @Published var isLoading = false
    @Published var isSaving = false
    @Published var statusMessage: String?
    @Published var errorMessage: String?

    private let repository: DailyCheckInRepository
    private let userID: String

    init(repository: DailyCheckInRepository, userID: String) {
        self.repository = repository
        self.userID = userID
    }

    var scores: DailyScores {
        HealthScoring.computeDailyScores(draft)
    }

    var flags: ExecutionFlags {
        HealthScoring.executionFlags(draft)
    }

    func loadToday() async {
        isLoading = true
        errorMessage = nil
        statusMessage = nil
        defer { isLoading = false }

        do {
            let today = DateISO.today()
            if let existing = try await repository.checkIn(on: today, userID: userID) {
                draft = existing
                statusMessage = "Loaded today's entry."
            } else {
                draft = .empty(date: today)
                statusMessage = "Ready for today's check-in."
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func save() async {
        isSaving = true
        errorMessage = nil
        statusMessage = nil
        defer { isSaving = false }

        do {
            draft.updatedAt = DateISO.nowDateTime()
            draft = try await repository.upsert(draft, userID: userID)
            statusMessage = "Saved to Supabase."
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}


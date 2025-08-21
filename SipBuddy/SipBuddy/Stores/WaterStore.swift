import Foundation
import Combine

final class WaterStore: ObservableObject {
    // MARK: - Published State
    @Published private(set) var dailyTotalsByKey: [String: Double] = [:] // key: YYYY-MM-DD
    @Published var dailyGoalOunces: Double = 64.0

    // MARK: - Persistence
    private let userDefaults: UserDefaults
    private let persistenceKeyState: String = "com.sipbuddy.state.v1"
    private let persistenceKeyGoal: String = "com.sipbuddy.goal.v1"

    private var cancellables: Set<AnyCancellable> = []
    private var dayChangeTimer: Timer?
    private var currentDayKey: String = DateUtils.dateKey(Date())

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        loadFromDisk()
        bindAutoSave()
        startDayChangeObserver()
    }

    // MARK: - Bootstrap
    func bootstrapOnLaunch() {
        // Ensure today key exists
        _ = todayTotal
    }

    private func startDayChangeObserver() {
        dayChangeTimer?.invalidate()
        dayChangeTimer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true, block: { [weak self] _ in
            guard let self = self else { return }
            let newKey = DateUtils.dateKey(Date())
            if newKey != self.currentDayKey {
                self.currentDayKey = newKey
                // Touch published state so views refresh for new day
                self.dailyTotalsByKey[newKey] = self.dailyTotalsByKey[newKey, default: 0]
            }
        })
    }

    // MARK: - Derived
    var todayKey: String {
        DateUtils.dateKey(Date())
    }

    var todayTotal: Double {
        get { dailyTotalsByKey[todayKey, default: 0] }
        set { dailyTotalsByKey[todayKey] = max(0, newValue) }
    }

    var progress: Double {
        guard dailyGoalOunces > 0 else { return 0 }
        return min(1.0, todayTotal / dailyGoalOunces)
    }

    // MARK: - Intents
    func addIntake(ounces: Double) {
        guard ounces > 0 else { return }
        todayTotal += ounces
    }

    func setDailyGoal(_ ounces: Double) {
        guard ounces >= 8, ounces <= 256 else { return }
        dailyGoalOunces = ounces
    }

    func clearToday() {
        dailyTotalsByKey[todayKey] = 0
    }

    // MARK: - Trends
    func lastNDaysTotals(_ days: Int) -> [DayTotal] {
        let calendar = Calendar.current
        return (0..<days).compactMap { offset in
            guard let date = calendar.date(byAdding: .day, value: -offset, to: Date()) else { return nil }
            let key = DateUtils.dateKey(date)
            let total = dailyTotalsByKey[key, default: 0]
            return DayTotal(id: key, date: date, totalOunces: total)
        }.sorted { $0.date < $1.date }
    }

    // MARK: - Persistence (UserDefaults JSON)
    private struct PersistedState: Codable {
        let dailyTotalsByKey: [String: Double]
    }

    private func bindAutoSave() {
        Publishers.CombineLatest($dailyTotalsByKey, $dailyGoalOunces)
            .debounce(for: .milliseconds(200), scheduler: DispatchQueue.main)
            .sink { [weak self] _, _ in
                self?.saveToDisk()
            }
            .store(in: &cancellables)
    }

    private func saveToDisk() {
        let encoder = JSONEncoder()
        let state = PersistedState(dailyTotalsByKey: dailyTotalsByKey)
        if let data = try? encoder.encode(state) {
            userDefaults.set(data, forKey: persistenceKeyState)
        }
        userDefaults.set(dailyGoalOunces, forKey: persistenceKeyGoal)
    }

    private func loadFromDisk() {
        if let data = userDefaults.data(forKey: persistenceKeyState) {
            let decoder = JSONDecoder()
            if let state = try? decoder.decode(PersistedState.self, from: data) {
                dailyTotalsByKey = state.dailyTotalsByKey
            }
        }
        if userDefaults.object(forKey: persistenceKeyGoal) != nil {
            dailyGoalOunces = userDefaults.double(forKey: persistenceKeyGoal)
        }
    }
}


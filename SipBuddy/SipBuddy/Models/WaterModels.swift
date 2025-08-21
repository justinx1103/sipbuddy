import Foundation

struct WaterEntry: Codable, Identifiable, Hashable {
    let id: UUID
    let date: Date
    let ounces: Double

    init(id: UUID = UUID(), date: Date = Date(), ounces: Double) {
        self.id = id
        self.date = date
        self.ounces = ounces
    }
}

struct DayTotal: Codable, Identifiable, Hashable {
    let id: String // YYYY-MM-DD
    let date: Date
    let totalOunces: Double
}

enum MascotMood: String {
    case thirsty
    case content
    case happy
    case ecstatic

    static func forProgress(_ progress: Double) -> MascotMood {
        switch progress {
        case ..<0.25: return .thirsty
        case ..<0.6: return .content
        case ..<1.0: return .happy
        default: return .ecstatic
        }
    }
}


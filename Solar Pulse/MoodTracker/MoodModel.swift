import Foundation
import SwiftData
import SwiftUI

// MARK: - Mood Type
enum MoodType: Int, CaseIterable, Codable {
    case terrible = 1
    case bad = 2
    case okay = 3
    case good = 4
    case great = 5

    var emoji: String {
        switch self {
        case .terrible: return "😞"
        case .bad: return "😔"
        case .okay: return "😐"
        case .good: return "😊"
        case .great: return "😄"
        }
    }

    var color: Color {
        switch self {
        case .terrible: return .red
        case .bad: return .orange
        case .okay: return .yellow
        case .good: return Color(red: 0.31, green: 0.80, blue: 0.77)
        case .great: return Color(red: 0.42, green: 0.39, blue: 1.0)
        }
    }

    var localizedName: String {
        switch self {
        case .terrible: return L10n.moodTerrible
        case .bad: return L10n.moodBad
        case .okay: return L10n.moodOkay
        case .good: return L10n.moodGood
        case .great: return L10n.moodGreat
        }
    }

    var sparkleIcon: String {
        switch self {
        case .terrible: return "cloud.rain.fill"
        case .bad: return "cloud.fill"
        case .okay: return "cloud.sun.fill"
        case .good: return "sun.max.fill"
        case .great: return "sparkles"
        }
    }
}

// MARK: - Mood Entry Model
@Model
final class MoodEntry {
    @Attribute(.unique) var id: UUID
    var moodValue: Int
    var note: String
    var date: Date

    init(mood: MoodType, note: String = "", date: Date = .now) {
        self.id = UUID()
        self.moodValue = mood.rawValue
        self.note = note
        self.date = date
    }

    var mood: MoodType {
        get { MoodType(rawValue: moodValue) ?? .okay }
        set { moodValue = newValue.rawValue }
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(date)
    }
}

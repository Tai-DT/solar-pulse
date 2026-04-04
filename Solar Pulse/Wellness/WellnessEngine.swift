import Foundation
import SwiftData
import SwiftUI

struct WellnessEngine {
    struct ScoreBreakdown {
        let totalScore: Int
        let habitScore: Int
        let heartScore: Int
        let moodScore: Int
        let habitDetail: String
        let heartDetail: String
        let moodDetail: String
        var level: WellnessLevel { WellnessLevel.from(score: totalScore) }
    }

    static func calculate(habits: [Habit], heartRateRecords: [HeartRateRecord], moodEntries: [MoodEntry]) -> ScoreBreakdown {
        let habitScore = calculateHabitScore(habits)
        let heartScore = calculateHeartScore(heartRateRecords)
        let moodScore = calculateMoodScore(moodEntries)
        let total = Int(Double(habitScore) * 0.4 + Double(heartScore) * 0.3 + Double(moodScore) * 0.3)
        return ScoreBreakdown(totalScore: min(100, max(0, total)), habitScore: habitScore, heartScore: heartScore, moodScore: moodScore, habitDetail: habitDetail(habits), heartDetail: heartDetail(heartRateRecords), moodDetail: moodDetail(moodEntries))
    }

    private static func calculateHabitScore(_ habits: [Habit]) -> Int {
        guard !habits.isEmpty else { return 0 }
        let weeklyRates = habits.map(\.weeklyProgress)
        let avgRate = weeklyRates.reduce(0, +) / Double(weeklyRates.count)
        let bestStreak = habits.map(\.currentStreak).max() ?? 0
        let streakBonus = min(Double(bestStreak) * 2.0, 20.0)
        return min(100, Int(avgRate * 80 + streakBonus))
    }

    private static func habitDetail(_ habits: [Habit]) -> String {
        guard !habits.isEmpty else { return L10n.wellnessNoHabits }
        let completedToday = habits.filter(\.isCompletedToday).count
        return "\(completedToday)/\(habits.count) \(L10n.wellnessCompletedToday)"
    }

    private static func calculateHeartScore(_ records: [HeartRateRecord]) -> Int {
        guard !records.isEmpty else { return 50 }
        let recentRecords = Array(records.prefix(10))
        let avgBPM = recentRecords.map(\.bpm).reduce(0, +) / recentRecords.count
        let bpmScore: Double
        switch avgBPM {
        case ..<60: bpmScore = 95
        case 60..<70: bpmScore = 85
        case 70..<80: bpmScore = 70
        case 80..<90: bpmScore = 55
        case 90..<100: bpmScore = 40
        default: bpmScore = 25
        }
        let latestHRV = recentRecords.first?.hrv ?? 0
        let hrvBonus: Double
        switch latestHRV {
        case 50...: hrvBonus = 15
        case 30..<50: hrvBonus = 8
        case 20..<30: hrvBonus = 0
        default: hrvBonus = -5
        }
        return min(100, max(0, Int(bpmScore + hrvBonus)))
    }

    private static func heartDetail(_ records: [HeartRateRecord]) -> String {
        guard let latest = records.first else { return L10n.wellnessNoHeartData }
        return "\(latest.bpm) BPM \u{00B7} \(latest.zone.localizedName)"
    }

    private static func calculateMoodScore(_ entries: [MoodEntry]) -> Int {
        guard !entries.isEmpty else { return 50 }
        let calendar = Calendar.current
        let sevenDaysAgo = calendar.date(byAdding: .day, value: -7, to: .now) ?? .now
        let recentEntries = entries.filter { $0.date >= sevenDaysAgo }
        guard !recentEntries.isEmpty else { return 50 }
        let avgMood = Double(recentEntries.map(\.moodValue).reduce(0, +)) / Double(recentEntries.count)
        let moodBaseScore = (avgMood - 1.0) / 4.0 * 80
        let uniqueDays = Set(recentEntries.map { calendar.startOfDay(for: $0.date) }).count
        let consistencyBonus = min(Double(uniqueDays) * 3.0, 20.0)
        return min(100, max(0, Int(moodBaseScore + consistencyBonus)))
    }

    private static func moodDetail(_ entries: [MoodEntry]) -> String {
        guard let latest = entries.first else { return L10n.wellnessNoMoodData }
        return "\(latest.mood.emoji) \(latest.mood.localizedName)"
    }

    static func tips(for breakdown: ScoreBreakdown) -> [WellnessTip] {
        var tips: [WellnessTip] = []
        if breakdown.habitScore < 50 { tips.append(WellnessTip(icon: "flame.fill", color: .orange, text: L10n.wellnessTipHabits)) }
        if breakdown.heartScore < 50 { tips.append(WellnessTip(icon: "heart.fill", color: .red, text: L10n.wellnessTipHeart)) }
        if breakdown.moodScore < 50 { tips.append(WellnessTip(icon: "face.smiling", color: .yellow, text: L10n.wellnessTipMood)) }
        if tips.isEmpty { tips.append(WellnessTip(icon: "sparkles", color: .purple, text: L10n.wellnessTipGreat)) }
        return tips
    }
}

enum WellnessLevel: String {
    case needsAttention, fair, good, excellent
    var localizedName: String {
        switch self {
        case .needsAttention: return L10n.wellnessNeedsAttention
        case .fair: return L10n.wellnessFair
        case .good: return L10n.wellnessGood
        case .excellent: return L10n.wellnessExcellent
        }
    }
    var color: Color {
        switch self {
        case .needsAttention: return .red
        case .fair: return .orange
        case .good: return Color(red: 0.31, green: 0.80, blue: 0.77)
        case .excellent: return Color(red: 0.42, green: 0.39, blue: 1.0)
        }
    }
    static func from(score: Int) -> WellnessLevel {
        switch score {
        case ..<30: return .needsAttention
        case 30..<55: return .fair
        case 55..<80: return .good
        default: return .excellent
        }
    }
}

struct WellnessTip: Identifiable {
    let id = UUID()
    let icon: String
    let color: Color
    let text: String
}

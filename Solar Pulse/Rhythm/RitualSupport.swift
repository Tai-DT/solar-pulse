import Foundation
import SwiftUI

struct RitualPackHabitBlueprint: Identifiable {
    let id: String
    let name: String
    let icon: HabitIcon
    let color: HabitColor
    let category: HabitCategory
    let ritualWindow: HabitRitualWindow
    let targetPerWeek: Int
}

enum RitualPack: String, CaseIterable, Identifiable {
    case morningReset
    case focusBlock
    case eveningReset

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .morningReset: return "sunrise.fill"
        case .focusBlock: return "scope"
        case .eveningReset: return "moon.stars.fill"
        }
    }

    var tint: Color {
        switch self {
        case .morningReset: return AppTheme.Colors.coralAccent
        case .focusBlock: return AppTheme.Colors.mintFresh
        case .eveningReset: return AppTheme.Colors.warmGold
        }
    }

    var gradient: LinearGradient {
        switch self {
        case .morningReset:
            return LinearGradient(colors: [AppTheme.Colors.coralAccent, Color(red: 0.98, green: 0.74, blue: 0.48)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .focusBlock:
            return LinearGradient(colors: [Color(red: 0.11, green: 0.44, blue: 0.42), AppTheme.Colors.mintFresh], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .eveningReset:
            return LinearGradient(colors: [Color(red: 0.19, green: 0.19, blue: 0.39), Color(red: 0.42, green: 0.33, blue: 0.68)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    func title(for language: AppLanguage) -> String {
        switch (self, language) {
        case (.morningReset, .vietnamese): return "Morning Reset"
        case (.focusBlock, .vietnamese): return "Focus Block"
        case (.eveningReset, .vietnamese): return "Evening Reset"
        case (.morningReset, _): return "Morning Reset"
        case (.focusBlock, _): return "Focus Block"
        case (.eveningReset, _): return "Evening Reset"
        }
    }

    func detail(for language: AppLanguage) -> String {
        switch (self, language) {
        case (.morningReset, .vietnamese): return "3 ritual nhẹ để mở ngày với nước, ánh sáng và chuyển động."
        case (.focusBlock, .vietnamese): return "Một cụm ritual giữ tập trung, nhịp thở và break ngắn giữa ngày."
        case (.eveningReset, .vietnamese): return "Bộ ritual để hạ nhịp, phản chiếu ngày và chuẩn bị giấc ngủ."
        case (.morningReset, _): return "Three light rituals to open the day with hydration, light, and motion."
        case (.focusBlock, _): return "A ritual cluster for focus, breathing, and a clean midday reset."
        case (.eveningReset, _): return "A calm pack for slowing down, reflecting, and closing the day."
        }
    }

    func habits(for language: AppLanguage) -> [RitualPackHabitBlueprint] {
        switch (self, language) {
        case (.morningReset, .vietnamese):
            return [
                RitualPackHabitBlueprint(id: "hydrate", name: "Uống nước", icon: .water, color: .cyan, category: .health, ritualWindow: .morning, targetPerWeek: 7),
                RitualPackHabitBlueprint(id: "sunlight", name: "Tắm nắng", icon: .sun, color: .yellow, category: .lifestyle, ritualWindow: .morning, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "stretch", name: "Giãn cơ", icon: .yoga, color: .pink, category: .mindfulness, ritualWindow: .morning, targetPerWeek: 5),
            ]
        case (.focusBlock, .vietnamese):
            return [
                RitualPackHabitBlueprint(id: "deep-work", name: "Deep work", icon: .code, color: .indigo, category: .productivity, ritualWindow: .midday, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "walk-break", name: "Đi bộ ngắn", icon: .walking, color: .green, category: .fitness, ritualWindow: .midday, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "breathing", name: "Thở sâu", icon: .leaf, color: .mint, category: .mindfulness, ritualWindow: .midday, targetPerWeek: 5),
            ]
        case (.eveningReset, .vietnamese):
            return [
                RitualPackHabitBlueprint(id: "journal", name: "Viết journal", icon: .writing, color: .orange, category: .lifestyle, ritualWindow: .evening, targetPerWeek: 4),
                RitualPackHabitBlueprint(id: "read", name: "Đọc sách", icon: .book, color: .indigo, category: .learning, ritualWindow: .evening, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "sleep-reset", name: "Tắt điện thoại sớm", icon: .phone, color: .brown, category: .lifestyle, ritualWindow: .evening, targetPerWeek: 5),
            ]
        case (.morningReset, _):
            return [
                RitualPackHabitBlueprint(id: "hydrate", name: "Hydrate", icon: .water, color: .cyan, category: .health, ritualWindow: .morning, targetPerWeek: 7),
                RitualPackHabitBlueprint(id: "sunlight", name: "Sunlight", icon: .sun, color: .yellow, category: .lifestyle, ritualWindow: .morning, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "stretch", name: "Stretch", icon: .yoga, color: .pink, category: .mindfulness, ritualWindow: .morning, targetPerWeek: 5),
            ]
        case (.focusBlock, _):
            return [
                RitualPackHabitBlueprint(id: "deep-work", name: "Deep Work", icon: .code, color: .indigo, category: .productivity, ritualWindow: .midday, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "walk-break", name: "Walk Break", icon: .walking, color: .green, category: .fitness, ritualWindow: .midday, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "breathing", name: "Breathing", icon: .leaf, color: .mint, category: .mindfulness, ritualWindow: .midday, targetPerWeek: 5),
            ]
        case (.eveningReset, _):
            return [
                RitualPackHabitBlueprint(id: "journal", name: "Journal", icon: .writing, color: .orange, category: .lifestyle, ritualWindow: .evening, targetPerWeek: 4),
                RitualPackHabitBlueprint(id: "read", name: "Read", icon: .book, color: .indigo, category: .learning, ritualWindow: .evening, targetPerWeek: 5),
                RitualPackHabitBlueprint(id: "sleep-reset", name: "Phone Down Early", icon: .phone, color: .brown, category: .lifestyle, ritualWindow: .evening, targetPerWeek: 5),
            ]
        }
    }
}

struct RhythmCoachNote: Identifiable {
    let id: String
    let symbol: String
    let tint: Color
    let title: String
    let detail: String
    let actionTitle: String
}

enum RhythmCoach {
    static func primaryNote(habits: [Habit], heartRateRecords: [HeartRateRecord], moodEntries: [MoodEntry], language: AppLanguage) -> RhythmCoachNote {
        let incomplete = habits.filter { !$0.isCompletedToday }.sorted {
            if $0.ritualWindow.rawValue == $1.ritualWindow.rawValue { return $0.weeklyProgress < $1.weeklyProgress }
            return ritualOrder($0.ritualWindow) < ritualOrder($1.ritualWindow)
        }
        let latestHeartDate = heartRateRecords.first?.date
        let hasRecentHeart = latestHeartDate.map { Calendar.current.isDate($0, inSameDayAs: .now) } ?? false
        let todayMood = moodEntries.first(where: \.isToday)

        if habits.isEmpty {
            return RhythmCoachNote(id: "create-first", symbol: "plus.circle.fill", tint: AppTheme.Colors.coralAccent, title: language == .vietnamese ? "Bắt đầu bằng một ritual pack" : "Start with a ritual pack", detail: language == .vietnamese ? "Tạo một cụm habit theo buổi để app có cadence thật ngay từ ngày đầu." : "Create a time-based habit cluster so the app starts with a real cadence from day one.", actionTitle: language == .vietnamese ? "Thêm ritual" : "Add ritual")
        }
        if let todayMood, todayMood.moodValue <= MoodType.bad.rawValue {
            return RhythmCoachNote(id: "low-mood", symbol: "sparkles", tint: AppTheme.Colors.warmGold, title: language == .vietnamese ? "Giữ nhịp nhẹ hôm nay" : "Keep the pace lighter today", detail: language == .vietnamese ? "Tâm trạng hôm nay đang thấp. Chốt một ritual nhỏ và tránh mở quá nhiều mục tiêu." : "Today's mood is running low. Close one small ritual instead of opening too many goals.", actionTitle: language == .vietnamese ? "Chốt một việc nhỏ" : "Close one small step")
        }
        if !hasRecentHeart {
            return RhythmCoachNote(id: "capture-heart", symbol: "heart.text.square.fill", tint: AppTheme.Colors.coralAccent, title: language == .vietnamese ? "Chụp heart snapshot mới" : "Capture a fresh heart snapshot", detail: language == .vietnamese ? "Bạn chưa có pulse mới cho hôm nay. Một lượt đo ngắn sẽ làm dashboard và wellness đọc đúng trạng thái hiện tại hơn." : "There is no fresh pulse reading for today. A short capture will sharpen the dashboard and wellness story.", actionTitle: language == .vietnamese ? "Mở Pulse Lab" : "Open Pulse Lab")
        }
        if let focus = incomplete.first {
            return RhythmCoachNote(id: "focus-\(focus.id.uuidString)", symbol: focus.ritualWindow.icon, tint: focus.themeColor, title: language == .vietnamese ? "Ritual nên chốt tiếp theo" : "Best ritual to close next", detail: language == .vietnamese ? "\(focus.name) đang thuộc nhịp \(focus.ritualWindow.title(for: language).lowercased()). Hoàn thành nó sẽ kéo cadence tuần lên rõ nhất." : "\(focus.name) sits in your \(focus.ritualWindow.title(for: language).lowercased()) flow. Closing it now gives the clearest lift to weekly cadence.", actionTitle: language == .vietnamese ? "Xem chi tiết" : "Open detail")
        }
        return RhythmCoachNote(id: "all-closed", symbol: "checkmark.seal.fill", tint: AppTheme.Colors.mintFresh, title: language == .vietnamese ? "Nhịp hôm nay đã kín" : "Today's rhythm is sealed", detail: language == .vietnamese ? "Các ritual chính đã hoàn thành. Đây là lúc tốt để ghi mood hoặc đọc lại wellness picture." : "The core rituals are already closed. This is a good moment to log mood or review the wellness picture.", actionTitle: language == .vietnamese ? "Mở Wellness" : "Open Wellness")
    }

    static func recoveryLane(habits: [Habit], heartRateRecords: [HeartRateRecord], moodEntries: [MoodEntry], language: AppLanguage) -> [RhythmCoachNote] {
        var notes: [RhythmCoachNote] = []
        let incompleteCount = habits.filter { !$0.isCompletedToday }.count
        if incompleteCount > 0 {
            notes.append(RhythmCoachNote(id: "habit-gap", symbol: "flame.fill", tint: AppTheme.Colors.coralAccent, title: language == .vietnamese ? "Lấp khoảng trống habit" : "Close the habit gap", detail: language == .vietnamese ? "Bạn còn \(incompleteCount) ritual chưa hoàn thành hôm nay. Chỉ cần chốt một ritual đầu tiên để kéo nhịp quay lại." : "You still have \(incompleteCount) unfinished rituals today. Closing one is enough to pull momentum back in.", actionTitle: language == .vietnamese ? "Mở Habits" : "Open Habits"))
        }
        if moodEntries.first(where: \.isToday) == nil {
            notes.append(RhythmCoachNote(id: "mood-missing", symbol: "face.smiling.fill", tint: AppTheme.Colors.warmGold, title: language == .vietnamese ? "Thêm reflection cho hôm nay" : "Add today's reflection", detail: language == .vietnamese ? "Mood chưa được ghi cho hôm nay nên wellness picture vẫn còn thiếu một trụ cột." : "Today's mood has not been logged yet, so one pillar of the wellness picture is still missing.", actionTitle: language == .vietnamese ? "Mở Mood" : "Open Mood"))
        }
        if heartRateRecords.isEmpty || !(heartRateRecords.first.map { Calendar.current.isDate($0.date, inSameDayAs: .now) } ?? false) {
            notes.append(RhythmCoachNote(id: "heart-missing", symbol: "heart.fill", tint: AppTheme.Colors.mintFresh, title: language == .vietnamese ? "Làm mới dữ liệu nhịp tim" : "Refresh heart data", detail: language == .vietnamese ? "Heart snapshot hôm nay chưa có hoặc đã cũ. Một lượt đo mới sẽ làm insight đáng tin hơn." : "Today's heart snapshot is missing or stale. A fresh capture makes the insight more reliable.", actionTitle: language == .vietnamese ? "Đo mới" : "Measure now"))
        }
        if notes.isEmpty {
            notes.append(RhythmCoachNote(id: "steady-state", symbol: "sparkles", tint: AppTheme.Colors.mintFresh, title: language == .vietnamese ? "Cadence đang rất đẹp" : "Cadence looks strong", detail: language == .vietnamese ? "Ba trụ cột đều đã có dữ liệu. Hãy giữ nhịp hiện tại và xem điểm wellness như một story, không chỉ là con số." : "All three pillars already have signal. Hold the current pace and read wellness as a story, not just a score.", actionTitle: language == .vietnamese ? "Xem story" : "Read the story"))
        }
        return notes
    }

    private static func ritualOrder(_ window: HabitRitualWindow) -> Int {
        switch window {
        case .morning: return 0
        case .midday: return 1
        case .evening: return 2
        case .anytime: return 3
        }
    }
}

import Foundation
import SwiftData

enum AppLaunchOptions {
    static let isScreenshotMode = ProcessInfo.processInfo.arguments.contains("UITEST_SCREENSHOTS")

    static var preferredLanguage: AppLanguage {
        let rawValue = ProcessInfo.processInfo.environment["APP_LANGUAGE_CODE"] ?? AppLanguage.vietnamese.rawValue
        return AppLanguage(rawValue: rawValue) ?? .vietnamese
    }
}

enum AppStoreScreenshotSeeder {
    @MainActor
    static func seedIfNeeded(in container: ModelContainer) {
        guard AppLaunchOptions.isScreenshotMode else { return }

        let context = container.mainContext
        UserDefaults.standard.set(true, forKey: "has_seen_wellness_intro")
        seedHabits(in: context)
        seedHeartRateRecords(in: context)
        seedMoodEntries(in: context)

        do {
            try context.save()
        } catch {
            assertionFailure("Unable to seed screenshot data: \(error)")
        }
    }

    private static func seedHabits(in context: ModelContext) {
        let configs: [(String, HabitIcon, HabitColor, HabitCategory, HabitRitualWindow, Int, [Int])] = [
            ("Đọc sách", .book, .indigo, .learning, .evening, 5, [0, -1, -2, -4, -7]),
            ("Tập thể dục", .running, .orange, .fitness, .midday, 4, [0, -1, -3, -5]),
            ("Thiền", .meditation, .purple, .mindfulness, .morning, 7, [0, -1, -2, -3, -4]),
            ("Uống nước", .water, .cyan, .health, .morning, 7, [0, -2, -4, -6]),
        ]

        for (index, config) in configs.enumerated() {
            let createdAt = Calendar.current.date(byAdding: .day, value: -(index + 1), to: .now) ?? .now
            let habit = Habit(
                name: config.0,
                reminderHour: 7 + index,
                reminderMinute: index * 10,
                icon: config.1,
                color: config.2,
                category: config.3,
                ritualWindow: config.4,
                targetPerWeek: config.5,
                createdAt: createdAt
            )
            context.insert(habit)

            for offset in config.6 {
                guard let date = Calendar.current.date(byAdding: .day, value: offset, to: .now) else {
                    continue
                }
                context.insert(HabitLog(habit: habit, date: date, completed: true))
            }
        }
    }

    private static func seedHeartRateRecords(in context: ModelContext) {
        let samples: [(Int, Int, [Double])] = [
            (0, 76, [810, 795, 802, 788, 799]),
            (-1, 72, [835, 820, 828, 810, 818]),
            (-2, 80, [780, 770, 775, 768, 772]),
            (-3, 74, [825, 818, 822, 815, 820]),
            (-4, 78, [795, 790, 788, 792, 786]),
            (-5, 82, [760, 755, 748, 752, 746]),
            (-6, 70, [860, 850, 845, 852, 848]),
        ]

        for sample in samples {
            guard let date = Calendar.current.date(byAdding: .day, value: sample.0, to: .now) else {
                continue
            }
            context.insert(HeartRateRecord(bpm: sample.1, date: date, rrIntervals: sample.2))
        }
    }

    private static func seedMoodEntries(in context: ModelContext) {
        let samples: [(Int, MoodType, String)] = [
            (0, .good, "Tập trung tốt và giữ được nhịp làm việc."),
            (-1, .great, "Ngày rất ổn, ngủ đủ và hoàn thành nhiều việc."),
            (-2, .okay, "Bình thường nhưng vẫn giữ được routine."),
            (-3, .good, "Có năng lượng để hoàn thành các mục tiêu nhỏ."),
            (-4, .bad, "Hơi mệt nên cần nhịp nhẹ hơn."),
            (-5, .good, "Ổn định trở lại sau khi đi bộ và nghỉ ngắn."),
        ]

        for sample in samples {
            guard let date = Calendar.current.date(byAdding: .day, value: sample.0, to: .now) else {
                continue
            }
            context.insert(MoodEntry(mood: sample.1, note: sample.2, date: date))
        }
    }
}

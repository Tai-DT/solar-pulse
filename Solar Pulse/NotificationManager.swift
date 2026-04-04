import Foundation
import UserNotifications

final class NotificationManager {
    static let shared = NotificationManager()

    private let notificationCenter = UNUserNotificationCenter.current()

    private init() {}

    func requestAuthorization(completion: @escaping (Bool, Error?) -> Void) {
        notificationCenter.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            completion(granted, error)
        }
    }

    func scheduleNotification(for habit: Habit) {
        guard let reminderHour = habit.reminderHour, let reminderMinute = habit.reminderMinute else { return }

        let content = UNMutableNotificationContent()
        content.title = habit.name
        content.body = L10n.notifBody
        content.sound = .default

        var triggerDateComponents = DateComponents()
        triggerDateComponents.hour = reminderHour
        triggerDateComponents.minute = reminderMinute

        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: habit.id.uuidString,
            content: content,
            trigger: trigger
        )

        notificationCenter.add(request) { error in
            if let error {
                print("Error scheduling notification for habit \(habit.name): \(error)")
            }
        }
    }

    func cancelNotification(for habit: Habit) {
        notificationCenter.removePendingNotificationRequests(withIdentifiers: [habit.id.uuidString])
    }

    func isNotificationScheduled(for habit: Habit, completion: @escaping (Bool) -> Void) {
        notificationCenter.getPendingNotificationRequests { requests in
            let isScheduled = requests.contains { $0.identifier == habit.id.uuidString }
            completion(isScheduled)
        }
    }
}

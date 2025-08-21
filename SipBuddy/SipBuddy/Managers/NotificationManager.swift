import Foundation
import UserNotifications

final class NotificationManager: ObservableObject {
    @Published private(set) var authorizationStatus: UNAuthorizationStatus = .notDetermined

    private let cuteMessages: [String] = [
        "Your plants need water… and so do you 🌱",
        "Sip sip hooray! 💧",
        "Hydration check: treat yourself to a sip ✨",
        "Be like a river—keep flowing 🚰",
        "Tiny sips, big energy! ⚡️",
        "Your cells say thanks for the water 🧬"
    ]

    init() {
        refreshAuthorizationStatus()
    }

    func requestAuthorization(completion: ((Bool)->Void)? = nil) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { [weak self] granted, _ in
            DispatchQueue.main.async {
                self?.refreshAuthorizationStatus()
                completion?(granted)
            }
        }
    }

    func refreshAuthorizationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { [weak self] settings in
            DispatchQueue.main.async {
                self?.authorizationStatus = settings.authorizationStatus
            }
        }
    }

    func scheduleHydrationReminders() {
        // Clear existing hydration notifications
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()

        let hours: [Int] = [9, 11, 13, 15, 17, 19, 21]
        for hour in hours {
            let content = UNMutableNotificationContent()
            content.title = "Sip Buddy"
            content.body = cuteMessages.randomElement() ?? "Time for a refreshing sip! 💧"
            content.sound = .default

            var dateComponents = DateComponents()
            dateComponents.hour = hour
            dateComponents.minute = 0

            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
            let request = UNNotificationRequest(identifier: "hydration_\(hour)", content: content, trigger: trigger)
            UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
        }
    }
}


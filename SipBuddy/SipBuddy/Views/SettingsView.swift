import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var waterStore: WaterStore
    @EnvironmentObject private var notificationManager: NotificationManager

    @State private var tempGoal: Double = 64

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Daily Goal")) {
                    HStack {
                        Slider(value: Binding(
                            get: { waterStore.dailyGoalOunces },
                            set: { waterStore.setDailyGoal($0) }
                        ), in: 32...160, step: 4) {
                            Text("Daily Goal")
                        }
                        Text("\(Int(waterStore.dailyGoalOunces)) oz")
                            .monospacedDigit()
                            .frame(width: 80, alignment: .trailing)
                    }
                }

                Section(header: Text("Reminders"), footer: Text("Schedules cute hydration nudges every 2 hours from 9 AM to 9 PM.")) {
                    switch notificationManager.authorizationStatus {
                    case .authorized, .provisional, .ephemeral:
                        Button("Reschedule Hydration Reminders") {
                            notificationManager.scheduleHydrationReminders()
                        }
                    case .denied:
                        Text("Notifications are disabled. Enable in Settings app.")
                            .foregroundColor(.secondary)
                    case .notDetermined:
                        Button("Enable Reminders") {
                            notificationManager.requestAuthorization { granted in
                                if granted {
                                    notificationManager.scheduleHydrationReminders()
                                }
                            }
                        }
                    @unknown default:
                        EmptyView()
                    }
                }

                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(WaterStore())
            .environmentObject(NotificationManager())
    }
}


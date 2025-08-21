import SwiftUI

@main
struct SipBuddyApp: App {
    @StateObject private var waterStore: WaterStore = WaterStore()
    @StateObject private var notificationManager: NotificationManager = NotificationManager()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(waterStore)
                .environmentObject(notificationManager)
                .onAppear {
                    waterStore.bootstrapOnLaunch()
                    notificationManager.requestAuthorization { granted in
                        if granted {
                            notificationManager.scheduleHydrationReminders()
                        }
                    }
                }
        }
    }
}


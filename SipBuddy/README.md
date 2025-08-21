## Sip Buddy

Cute SwiftUI water-tracking app that helps you drink enough water every day with quick logging, progress visualization, gentle reminders, and trend charts.

### Features
- Track daily intake toward a default 64 oz goal
- Quick add buttons: +8, +12, +16 oz and custom entry
- Progress ring and cheerful mascot that brightens as you hydrate 💧
- Local notifications every 2 hours from 9 AM to 9 PM with cute messages
- Persistent storage via UserDefaults (Core Data can be added later)
- Weekly and monthly trends using Swift Charts (iOS 16+)

### Requirements
- Xcode 15+
- iOS 16+

### Getting Started
1. Open Xcode and create a new iOS App project named "SipBuddy" (SwiftUI + Swift).
2. Quit Xcode.
3. Copy the contents of the `SipBuddy` folder from this repo into your new project's `SipBuddy` source folder (replace the generated files).
4. Re-open the project in Xcode.
5. Update Bundle Identifier and select your development team for signing.
6. Run on a simulator or device.

Optional (XcodeGen): If you prefer, you can create a `project.yml` and generate an Xcode project, but the above steps are fastest.

### App Structure (MVVM)
- Models: `WaterModels.swift`
- Store: `WaterStore.swift` (ObservableObject, persistence)
- Managers: `NotificationManager.swift`
- Views: `HomeView`, `ProgressRingView`, `MascotView`, `TrendsView`, `SettingsView`, `RootTabView`
- Utils: `DateUtils.swift`
- App Entry: `SipBuddyApp.swift`

### Permissions
- Local Notifications: The app asks for permission from Settings or the first time you tap "Enable Reminders" in Settings.

### Notes
- Swift Charts requires iOS 16+. Trends will gracefully hide on older OS versions.
- Persistence uses `UserDefaults` with JSON encoding. This is easily swappable with Core Data later.

### Stretch Goals (not yet implemented)
- Streaks gamification
- Customizable goal and schedule (basic goal setting included)
- HealthKit water logging


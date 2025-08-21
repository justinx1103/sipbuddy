import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NavigationView { HomeView() }
                .tabItem {
                    Label("Home", systemImage: "drop.fill")
                }

            TrendsView()
                .tabItem {
                    Label("Trends", systemImage: "chart.line.uptrend.xyaxis")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}

struct RootTabView_Previews: PreviewProvider {
    static var previews: some View {
        RootTabView()
            .environmentObject(WaterStore())
            .environmentObject(NotificationManager())
    }
}


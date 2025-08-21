import SwiftUI
import Charts

struct TrendsView: View {
    @EnvironmentObject private var waterStore: WaterStore

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    GroupBox("This Week") {
                        Chart(waterStore.lastNDaysTotals(7)) { day in
                            BarMark(
                                x: .value("Day", day.date, unit: .day),
                                y: .value("Ounces", day.totalOunces)
                            )
                            .foregroundStyle(.blue.gradient)
                        }
                        .frame(height: 220)
                    }

                    GroupBox("This Month") {
                        Chart(waterStore.lastNDaysTotals(30)) { day in
                            LineMark(
                                x: .value("Day", day.date, unit: .day),
                                y: .value("Ounces", day.totalOunces)
                            )
                            .foregroundStyle(.mint)
                            AreaMark(
                                x: .value("Day", day.date, unit: .day),
                                y: .value("Ounces", day.totalOunces)
                            )
                            .foregroundStyle(.mint.opacity(0.25))
                        }
                        .frame(height: 240)
                    }
                }
                .padding(16)
            }
            .navigationTitle("Trends")
        }
    }
}

struct TrendsView_Previews: PreviewProvider {
    static var previews: some View {
        TrendsView().environmentObject(WaterStore())
    }
}


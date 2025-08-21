import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var waterStore: WaterStore

    @State private var customEntryText: String = ""
    @State private var showAddAlert: Bool = false

    private func addCustom() {
        let trimmed = customEntryText.trimmingCharacters(in: .whitespacesAndNewlines)
        if let value = Double(trimmed), value > 0 {
            waterStore.addIntake(ounces: value)
            customEntryText = ""
        } else {
            showAddAlert = true
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 16) {
                    ProgressRingView(progress: waterStore.progress, lineWidth: 16, size: 220)
                    Text("\(Int(waterStore.todayTotal)) / \(Int(waterStore.dailyGoalOunces)) oz")
                        .font(.title3.weight(.semibold))
                        .monospacedDigit()
                        .accessibilityLabel("Today total")
                }
                .padding(.top, 24)

                MascotView(mood: MascotMood.forProgress(waterStore.progress), size: 140)

                VStack(spacing: 12) {
                    Text("Quick Add")
                        .font(.headline)

                    HStack(spacing: 12) {
                        ForEach([8.0, 12.0, 16.0], id: \.self) { amount in
                            Button(action: { waterStore.addIntake(ounces: amount) }) {
                                Text("+\(Int(amount)) oz")
                                    .font(.body.weight(.semibold))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(Color.blue.opacity(0.15))
                                    .foregroundColor(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            }
                            .accessibilityLabel("Add \(Int(amount)) ounces")
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Custom Entry")
                        .font(.headline)

                    HStack(spacing: 12) {
                        TextField("e.g. 10", text: $customEntryText)
                            .keyboardType(.numberPad)
                            .textFieldStyle(.roundedBorder)
                            .frame(minHeight: 44)
                        Button(action: addCustom) {
                            Text("Add")
                                .font(.body.weight(.semibold))
                                .padding(.vertical, 10)
                                .padding(.horizontal, 16)
                                .background(Color.accentColor.opacity(0.15))
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        }
                    }
                }

                Button(role: .destructive) {
                    waterStore.clearToday()
                } label: {
                    Text("Reset Today")
                        .font(.footnote.weight(.semibold))
                }
                .padding(.top, 8)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
        .navigationTitle("Sip Buddy")
        .alert("Enter a valid number of ounces", isPresented: $showAddAlert) {
            Button("OK", role: .cancel) {}
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView { HomeView() }
            .environmentObject(WaterStore())
    }
}


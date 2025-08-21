import SwiftUI

struct ProgressRingView: View {
    let progress: Double // 0...1
    let lineWidth: CGFloat
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: CGFloat(min(max(progress, 0), 1)))
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [.blue, .cyan, .mint, .blue]),
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            Text(String(format: "%.0f%%", min(max(progress, 0), 1) * 100))
                .font(.system(size: size * 0.18, weight: .bold, design: .rounded))
                .monospacedDigit()
        }
        .frame(width: size, height: size)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Hydration progress")
        .accessibilityValue(String(format: "%.0f percent", min(max(progress, 0), 1) * 100))
    }
}

struct ProgressRingView_Previews: PreviewProvider {
    static var previews: some View {
        ProgressRingView(progress: 0.66, lineWidth: 14, size: 220)
            .padding()
            .previewLayout(.sizeThatFits)
    }
}


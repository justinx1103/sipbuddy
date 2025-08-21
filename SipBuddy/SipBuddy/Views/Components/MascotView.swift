import SwiftUI

struct MascotView: View {
    let mood: MascotMood
    let size: CGFloat

    private var emoji: String {
        switch mood {
        case .thirsty: return "💧😐"
        case .content: return "💧🙂"
        case .happy: return "💧😊"
        case .ecstatic: return "💧😄"
        }
    }

    private var backgroundColor: Color {
        switch mood {
        case .thirsty: return Color.blue.opacity(0.15)
        case .content: return Color.cyan.opacity(0.2)
        case .happy: return Color.mint.opacity(0.25)
        case .ecstatic: return Color.green.opacity(0.3)
        }
    }

    var body: some View {
        Text(emoji)
            .font(.system(size: size * 0.3))
            .frame(width: size, height: size)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: size * 0.25, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: size * 0.25, style: .continuous)
                    .stroke(Color.white.opacity(0.4), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.08), radius: 10, x: 0, y: 6)
            .accessibilityLabel("Mascot mood")
            .accessibilityValue(mood.rawValue)
    }
}

struct MascotView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 16) {
            MascotView(mood: .thirsty, size: 140)
            MascotView(mood: .happy, size: 140)
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}


import SwiftUI

enum AppTheme {
    enum Colors {
        static let warmBone = Color(red: 0.99, green: 0.97, blue: 0.94)
        static let paper = Color(red: 1.00, green: 0.99, blue: 0.98)
        static let mist = Color(red: 0.88, green: 0.95, blue: 0.96)
        static let deepIndigo = Color(red: 0.10, green: 0.23, blue: 0.25)
        static let royalPurple = Color(red: 0.23, green: 0.56, blue: 0.58)
        static let coralAccent = Color(red: 0.94, green: 0.42, blue: 0.29)
        static let mintFresh = Color(red: 0.37, green: 0.79, blue: 0.73)
        static let warmGold = Color(red: 0.95, green: 0.76, blue: 0.32)
        static let softLavender = Color(red: 0.63, green: 0.80, blue: 0.88)
        static let deepNavy = Color(red: 0.05, green: 0.12, blue: 0.14)
        static let oceanNight = Color(red: 0.08, green: 0.18, blue: 0.20)
        static let petrolText = Color(red: 0.10, green: 0.19, blue: 0.21)
        static let mutedText = Color(red: 0.34, green: 0.34, blue: 0.31)
        static let surfaceCard = Color(red: 0.09, green: 0.18, blue: 0.20).opacity(0.94)
        static let surfaceBorder = Color.white.opacity(0.10)
        static let editorialBorder = Color(red: 0.90, green: 0.84, blue: 0.79)
        static let editorialShadow = Color(red: 0.08, green: 0.17, blue: 0.19).opacity(0.10)
    }

    enum Gradients {
        static let primaryBackground = LinearGradient(
            colors: [Colors.deepNavy, Colors.oceanNight, Color(red: 0.11, green: 0.25, blue: 0.24), Color(red: 0.17, green: 0.18, blue: 0.13)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let editorialBackground = LinearGradient(
            colors: [Colors.warmBone, Color(red: 0.95, green: 0.98, blue: 0.99), Color(red: 0.99, green: 0.95, blue: 0.91)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let cardGlass = LinearGradient(
            colors: [Color.white.opacity(0.08), Color.white.opacity(0.02)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let accentPurple = LinearGradient(
            colors: [Colors.coralAccent, Colors.warmGold],
            startPoint: .leading, endPoint: .trailing
        )
        static let accentCoral = LinearGradient(
            colors: [Colors.coralAccent, Color(red: 0.98, green: 0.62, blue: 0.46)],
            startPoint: .leading, endPoint: .trailing
        )
        static let accentMint = LinearGradient(
            colors: [Colors.mintFresh, Colors.softLavender],
            startPoint: .leading, endPoint: .trailing
        )
        static let wellnessGauge = LinearGradient(
            colors: [Colors.coralAccent, Colors.warmGold, Colors.mintFresh],
            startPoint: .leading, endPoint: .trailing
        )
        static let heroWave = LinearGradient(
            colors: [Colors.coralAccent, Colors.warmGold, Colors.royalPurple, Colors.deepIndigo],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let heartPulse = LinearGradient(
            colors: [Colors.coralAccent, Color(red: 0.97, green: 0.48, blue: 0.56), Colors.warmGold],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
    }

    enum Typography {
        static func headline(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
            .system(size: size, weight: weight, design: .rounded)
        }
        static func body(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
            .system(size: size, weight: weight)
        }
        static func editorial(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
            .system(size: size, weight: weight, design: .serif)
        }
    }

    enum CardStyle {
        static let cornerRadius: CGFloat = 24
        static let padding: CGFloat = 16

        static func glassBackground(cornerRadius: CGFloat = cornerRadius) -> some View {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(Colors.surfaceCard)
                .overlay(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous).stroke(Colors.surfaceBorder, lineWidth: 0.6))
                .shadow(color: .black.opacity(0.18), radius: 18, y: 8)
        }

        static func solidBackground(_ color: Color = Colors.surfaceCard, cornerRadius: CGFloat = cornerRadius) -> some View {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(color)
                .overlay(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous).stroke(Colors.surfaceBorder, lineWidth: 0.6))
        }

        static func editorialBackground(_ fill: Color = Colors.paper, cornerRadius: CGFloat = cornerRadius) -> some View {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(fill)
                .overlay(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous).stroke(Colors.editorialBorder.opacity(0.55), lineWidth: 1))
                .shadow(color: Colors.editorialShadow, radius: 18, y: 10)
        }
    }
}

extension View {
    func glassCard(cornerRadius: CGFloat = AppTheme.CardStyle.cornerRadius) -> some View {
        self.padding(AppTheme.CardStyle.padding).background(AppTheme.CardStyle.glassBackground(cornerRadius: cornerRadius))
    }
    func premiumBackground() -> some View {
        background(AppTheme.Gradients.primaryBackground.ignoresSafeArea())
    }
    func editorialBackground() -> some View {
        background(AppTheme.Gradients.editorialBackground.ignoresSafeArea())
    }
    func editorialCard(fill: Color = AppTheme.Colors.paper, cornerRadius: CGFloat = AppTheme.CardStyle.cornerRadius, padding: CGFloat = AppTheme.CardStyle.padding) -> some View {
        self.padding(padding).background(AppTheme.CardStyle.editorialBackground(fill, cornerRadius: cornerRadius))
    }
    func glowEffect(color: Color, radius: CGFloat = 20) -> some View {
        shadow(color: color.opacity(0.30), radius: radius, y: 6)
    }
}

import SwiftUI
import UIKit

struct MainTabView: View {
    @ObservedObject var localization = LocalizationManager.shared
    @State private var selectedTab = 0

    init() {
        Self.configureTabBarAppearance()
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .tabItem {
                    Label(L10n.tabDashboard, systemImage: "square.grid.2x2.fill")
                }
                .tag(0)

            ContentView()
                .tabItem {
                    Label(L10n.tabHabits, systemImage: "flame.fill")
                }
                .tag(1)

            MoodCheckInView()
                .tabItem {
                    Label(L10n.tabMood, systemImage: "face.smiling.fill")
                }
                .tag(2)

            HeartRateMeasureView()
                .tabItem {
                    Label(L10n.tabHeartRate, systemImage: "heart.fill")
                }
                .tag(3)

            WellnessScoreView()
                .tabItem {
                    Label(L10n.tabWellness, systemImage: "sparkles")
                }
                .tag(4)
        }
        .tint(AppTheme.Colors.coralAccent)
        .id(localization.currentLanguage)
    }

    private static func configureTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(AppTheme.Colors.warmBone)
        appearance.shadowColor = UIColor(AppTheme.Colors.editorialShadow)

        let selectedColor = UIColor(AppTheme.Colors.coralAccent)
        let normalColor = UIColor(AppTheme.Colors.petrolText.opacity(0.45))

        [appearance.stackedLayoutAppearance, appearance.inlineLayoutAppearance, appearance.compactInlineLayoutAppearance]
            .forEach { itemAppearance in
                itemAppearance.normal.iconColor = normalColor
                itemAppearance.normal.titleTextAttributes = [.foregroundColor: normalColor]
                itemAppearance.selected.iconColor = selectedColor
                itemAppearance.selected.titleTextAttributes = [.foregroundColor: selectedColor]
            }

        let tabBar = UITabBar.appearance()
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
    }
}

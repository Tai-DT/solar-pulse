//
//  SolarPulseApp.swift
//  Solar Pulse
//
//  Created by tai on 25/3/26.
//

import SwiftData
import SwiftUI

@main
struct SolarPulseApp: App {
    @StateObject private var localization = LocalizationManager.shared

    init() {
        if AppLaunchOptions.isScreenshotMode {
            localization.currentLanguage = AppLaunchOptions.preferredLanguage
        }
    }

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Habit.self,
            HabitLog.self,
            HeartRateRecord.self,
            MoodEntry.self,
        ])
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: AppLaunchOptions.isScreenshotMode
        )

        do {
            let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
            AppStoreScreenshotSeeder.seedIfNeeded(in: container)
            return container
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(localization)
        }
        .modelContainer(sharedModelContainer)
    }
}

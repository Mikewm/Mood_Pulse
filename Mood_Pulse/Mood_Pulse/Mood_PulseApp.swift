//
//  Mood_Pulse App.swift
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI
import SwiftData

// MARK: - Main App with iCloud Sync
@main
struct Mind_PulseApp: App {
    let container: ModelContainer
    
    init() {
        do {
            let schema = Schema([MoodEntry.self])
            let config = ModelConfiguration(schema: schema, cloudKitDatabase: .automatic)
            container = try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(container)
        }
    }
    
}
extension ModelContext {
    func fetchTodayEntry() -> MoodEntry? {
        let calendar = Calendar.current
        let todayStart = calendar.startOfDay(for: Date())
        guard let tomorrowStart = calendar.date(byAdding: .day, value: 1, to: todayStart) else { return nil }
        
        let predicate = #Predicate<MoodEntry> { entry in
            entry.date >= todayStart && entry.date < tomorrowStart
        }
        
        var descriptor = FetchDescriptor(predicate: predicate)
        descriptor.fetchLimit = 1
        
        return try? fetch(descriptor).first
    }
}

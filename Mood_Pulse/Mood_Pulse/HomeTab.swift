//
//  HomeTab.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI
import SwiftData 

struct HomeTab: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \MoodEntry.date, order: .reverse) private var entries: [MoodEntry]
    
    @State private var emotion: Double = 0.65
    @State private var stamina: Double = 0.55
    @State private var humor: Double = 0.65
    @State private var focus: Double = 0.78
    @State private var anxiety: Double = 0.20
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                HeaderView()
                FeatureTags()
                
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 340))], spacing: 24) {
                    MentalStateCard(entries: entries)
                    LogFeelingsCard(
                        emotion: $emotion,
                        stamina: $stamina,
                        humor: $humor,
                        focus: $focus,
                        anxiety: $anxiety,
                        modelContext: modelContext)
                    InsightsCard(entries: entries)
                   // AppleWatchCard()
                }
                .padding(.horizontal)
            }
            .padding(.vertical, 40)
        }
        .background(
            LinearGradient(colors: [.purple.opacity(0.1), .blue.opacity(0.05)],
                           startPoint: .top, endPoint: .bottom)
        )
        .onAppear { loadTodaysValues() }
    }
    
    private func loadTodaysValues() {
        if let today = todaysEntry() {
            emotion = today.emotion
            focus = today.focus
            stamina = today.stamina
            humor = today.humor
            anxiety = today.anxiety
        } else {
            if let predicted = predictValue(\.emotion, usingEmotion: emotion, stamina: stamina, humor: humor, focus: focus, anxiety: anxiety, from: entries) {
                emotion = predicted
            }
            if let predicted = predictValue(\.stamina, usingEmotion: emotion, stamina: stamina, humor: humor, focus: focus, anxiety: anxiety, from: entries) {
                stamina = predicted
            }
            if let predicted = predictValue(\.humor, usingEmotion: emotion, stamina: stamina, humor: humor, focus: focus, anxiety: anxiety, from: entries) {
                humor = predicted
            }
            if let predicted = predictValue(\.focus, usingEmotion: emotion, stamina: stamina, humor: humor, focus: focus, anxiety: anxiety, from: entries) {
                focus = predicted
            }
            if let predicted = predictValue(\.anxiety, usingEmotion: emotion, stamina: stamina, humor: humor, focus: focus, anxiety: anxiety, from: entries) {
                anxiety = predicted
            }
        }
    }
    
    private func todaysEntry() -> MoodEntry? {
        let calendar = Calendar.current
        return entries.first { calendar.isDateInToday($0.date) }
    }
    
    private func predictValue(_ keyPath: KeyPath<MoodEntry, Double>, usingEmotion emotion: Double, stamina: Double, humor: Double, focus: Double, anxiety: Double, from entries: [MoodEntry]) -> Double? {
        guard !entries.isEmpty else { return nil }
        let nearest = entries.min { entry1, entry2 in
            let d1 = pow(entry1.emotion - emotion, 2) +
                     pow(entry1.stamina - stamina, 2) +
                     pow(entry1.humor - humor, 2) +
                     pow(entry1.focus - focus, 2) +
                     pow(entry1.anxiety - anxiety, 2)
            let d2 = pow(entry2.emotion - emotion, 2) +
                     pow(entry2.stamina - stamina, 2) +
                     pow(entry2.humor - humor, 2) +
                     pow(entry2.focus - focus, 2) +
                     pow(entry2.anxiety - anxiety, 2)
            return d1 < d2
        }
        return nearest?[keyPath: keyPath]
    }
}

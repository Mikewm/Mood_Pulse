//
//  LogFeelingsCard.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI
import SwiftData

struct LogFeelingsCard: View {
    @Binding var emotion: Double
    @Binding var stamina: Double
    @Binding var humor: Double
    @Binding var focus: Double
    @Binding var anxiety: Double
    let modelContext: ModelContext
    
    var body: some View {
        CardView(title: "Log Your Feelings") {
            VStack(spacing: 20) {
                SliderRow(title: "Emotion", value: $emotion, color: .purple)
                SliderRow(title: "Stamina", value: $stamina, color: .orange)
                SliderRow(title: "Humor", value: $humor, color: .yellow)
                SliderRow(title: "Focus", value: $focus, color: .blue)
                SliderRow(title: "Anxiety", value: $anxiety, color: .red)
                
                Button("Save Entry") {
                    saveCurrentEntry()
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 8)
            }
        }
    }
    
    private func saveCurrentEntry() {
        if let todayEntry = modelContext.fetchTodayEntry() {
            todayEntry.emotion = emotion
            todayEntry.stamina = stamina
            todayEntry.humor = humor
            todayEntry.focus = focus
            todayEntry.anxiety = anxiety
        } else {
            let newEntry = MoodEntry(
                id:UUID(),
                date: Date(),
                emotion: emotion,
                stamina: stamina,
                humor: humor,
                focus: focus,
                anxiety: anxiety)
                modelContext.insert(newEntry)
        }
    }
}

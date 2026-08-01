//
//  MentalStateCard.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI

struct MentalStateCard: View {
    let entries: [MoodEntry]
    
    var body: some View {
        CardView(title: "Understand Your Mental State") {
            if let today = entries.first(where: { Calendar.current.isDateInToday($0.date) }) {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Today").font(.headline)
                    Text("Balanced State").font(.title2.bold())
                    Text("Insight\nYour state is stable today.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    MetricRow(name: "Emotion", value: Int(today.emotion * 100), color: .purple)
                    MetricRow(name: "Stamina", value: Int(today.stamina * 100), color: .orange)
                    MetricRow(name: "Humor", value: Int(today.humor * 100), color: .yellow)
                    MetricRow(name: "Focus", value: Int(today.focus * 100), color: .blue)
                    MetricRow(name: "Anxiety", value: Int(today.anxiety * 100), color: .red)
                }
            } else {
                Text("Log today's mood to see your current state")
                    .foregroundStyle(.secondary)
                    .padding()
            }
        }
    }
}

//
//  InsightsCard.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI
import Charts
struct InsightsCard: View {
    let entries: [MoodEntry]
    
    private var recentEntries: [MoodEntry] {
        Array(entries.sorted { $0.date > $1.date }.suffix(7))
    }
    
    private var avgFocus: Int {
        guard !recentEntries.isEmpty else { return 0 }
        return Int(recentEntries.reduce(0) { $0 + $1.focus } / Double(recentEntries.count) * 100)
    }
    
    private var avgEmotion: Int {
        guard !recentEntries.isEmpty else { return 0 }
        return Int(recentEntries.reduce(0) { $0 + $1.emotion } / Double(recentEntries.count) * 100)
    }
    
    var body: some View {
        CardView(title: "Insights & Patterns") {
            VStack(alignment: .leading, spacing: 16) {
                if let today = entries.first(where: { Calendar.current.isDateInToday($0.date) }) {
                    Text("Today: Focused & \(today.stamina > 0.5 ? "Energized" : "Tired")")
                        .font(.headline)
                }
                
                HStack {
                    VStack {
                        Text("\(avgFocus)%").font(.title.bold()).foregroundStyle(.blue)
                        Text("Avg Focus").font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    VStack {
                        Text("\(avgEmotion)%").font(.title.bold()).foregroundStyle(.purple)
                        Text("Avg Emotion").font(.caption).foregroundStyle(.secondary)
                    }
                }
                
                if recentEntries.count >= 2 {
                    Text("Last 7 days trend").font(.subheadline).foregroundStyle(.secondary)
                    Chart(recentEntries) { entry in
                        LineMark(x: .value("Day", entry.date, unit: .day),
                                 y: .value("Focus", entry.focus * 100))
                        .foregroundStyle(.blue)
                        .interpolationMethod(.catmullRom)
                    }
                    .frame(height: 100)
                    .chartYAxis(.hidden)
                    .chartXAxis(.hidden)
                    
                }
                
                HStack(spacing: 12) {
                    MoodBar(emoji: "😊", label: "Happy", value: recentEntries.filter { $0.emotion > 0.7 }.count, total: recentEntries.count)
                    MoodBar(emoji: "😐", label: "Neutral", value: recentEntries.filter { $0.emotion > 0.4 && $0.emotion <= 0.7 }.count, total: recentEntries.count)
                    MoodBar(emoji: "😟", label: "Stressed", value: recentEntries.filter { $0.emotion <= 0.4 }.count, total: recentEntries.count)
                }
            }
        }
    }
}

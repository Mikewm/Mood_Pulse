//
//  TrendsTab.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//

import SwiftUI
import SwiftData
import Charts

struct TrendsTab: View {
    @Query private var entries: [MoodEntry]
    
    private var sortedEntries: [MoodEntry] {
        entries.sorted { $0.date > $1.date }
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                if sortedEntries.count < 2 {
                    ContentUnavailableView("Not enough data yet",
                                           systemImage: "chart.line.uptrend.xyaxis",
                                           description: Text("Log several days to unlock trends"))
                } else {
                    
                    Chart(sortedEntries) { entry in
                        
                        LineMark(x: .value("Date", entry.date, unit: .day),
                                 y: .value("Emotion", entry.emotion * 100))
                        .foregroundStyle(.purple)
                        .symbol(Circle())
                        .interpolationMethod(.catmullRom)
                        LineMark(x: .value("Date", entry.date, unit: .day),
                                 y: .value("Stamina", entry.stamina * 100))
                        .foregroundStyle(.blue)
                        .symbol(Circle())
                        .interpolationMethod(.catmullRom)
                        LineMark(x: .value("Date", entry.date, unit: .day),
                                 y: .value("Humor", entry.humor * 100))
                        .foregroundStyle(.yellow)
                        .symbol(Circle())
                        .interpolationMethod(.catmullRom)
                        LineMark(x: .value("Date", entry.date, unit: .day),
                                 y: .value("Focus", entry.focus * 100))
                        .foregroundStyle(.orange)
                        .symbol(Circle())
                        .interpolationMethod(.catmullRom)
                        LineMark(x: .value("Date", entry.date, unit: .day),
                                 y: .value("Anxiety", entry.anxiety * 100))
                        .foregroundStyle(.red)
                        .symbol(Circle())
                        .interpolationMethod(.catmullRom)
                    }
                    
                    .frame(height: 320)
                    .padding()
                    .chartYAxis { AxisMarks(position: .leading) { value in
                        AxisGridLine()
                        AxisValueLabel("\(value.as(Int.self) ?? 0)%")
                    }}
                    .chartXAxis { AxisMarks(values: .stride(by: .day, count: 3)) { _ in
                        AxisGridLine()
                        AxisValueLabel(format: .dateTime.day())
                    }}
                    .chartLegend(position: .top)
                    
                    Text("Emotion = Purple • Stamina = Blue • Humor = Yellow • Focus = Orange • Anxiety = Red")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Wellness Trends")
            .padding()
        }
    }
}

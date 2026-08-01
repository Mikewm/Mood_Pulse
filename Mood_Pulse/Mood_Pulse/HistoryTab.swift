//
//  HistoryTab.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftData
import SwiftUI


struct HistoryTab: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \MoodEntry.date, order: .reverse) private var entries: [MoodEntry]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(entries) { entry in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(entry.formattedDate).font(.headline)
                        HStack(spacing: 16) {
                            MetricMini(name: "Emotion", value: Int(entry.emotion * 100))
                            MetricMini(name: "Stamina", value: Int(entry.stamina * 100))
                            MetricMini(name: "Humor", value: Int(entry.humor * 100))
                            MetricMini(name: "Focus", value: Int(entry.focus * 100))
                            MetricMini(name: "Anxiety", value: Int(entry.anxiety * 100))
                        }
                    }
                    .padding(.vertical, 4)
                }
                .onDelete(perform: deleteEntries)
            }
            .navigationTitle("Mood History")
            .overlay {
                if entries.isEmpty {
                    ContentUnavailableView("No entries yet",
                                           systemImage: "chart.bar",
                                           description: Text("Log your moods here"))
                }
            }
            .toolbar { if !entries.isEmpty { EditButton() } }
        }
    }
    
    private func deleteEntries(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(entries[index])
        }
    }
}

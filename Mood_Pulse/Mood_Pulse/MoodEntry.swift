//
//  MoodEntry.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//


// MARK: - MoodEntry Model (Shared)
import SwiftData
import Foundation

@Model
final class MoodEntry {
    @Attribute(.unique) var id: UUID
    var date: Date
    var emotion: Double     // 0.0 - 1.0
    var stamina: Double
    var humor: Double
    var focus: Double
    var anxiety: Double
    init(id: UUID, date: Date, emotion: Double, stamina: Double, humor: Double, focus: Double, anxiety: Double) {
        self.id = id
        self.date = date
        self.emotion = emotion
        self.stamina = stamina
        self.humor = humor
        self.focus = focus
        self.anxiety = anxiety
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

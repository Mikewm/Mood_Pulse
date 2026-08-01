//
//  SettingsTab.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI
import SwiftData
internal import UniformTypeIdentifiers

struct SettingsTab: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var entries: [MoodEntry]
    
    @AppStorage("dailyReminderEnabled") private var dailyReminderEnabled = false
    @State private var reminderTime = Date()
    @State private var showingExporter = false
    @State private var csvData: Data? = nil
    
    var body: some View {
        NavigationStack {
            List {
                Section("Notifications") {
                    Toggle("Daily Mood Reminder", isOn: $dailyReminderEnabled)
                        .onChange(of: dailyReminderEnabled) { _, enabled in
                            if enabled {
                                requestNotificationPermission()
                                scheduleDailyReminder()
                            } else {
                                UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
                            }
                        }
                    
                    if dailyReminderEnabled {
                        DatePicker("Reminder Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                            .onChange(of: reminderTime) { _, _ in scheduleDailyReminder() }
                    }
                }
                
                Section("Data Export") {
                    Button("Export All Data to CSV") {
                        csvData = generateCSV()
                        showingExporter = true
                    }
                    .disabled(entries.isEmpty)
                }
                
                Section("About") {
                    Text("Mood Pulse • Data syncs automatically via iCloud")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
            .fileExporter(isPresented: $showingExporter,
                          document: CSVDocument(data: csvData ?? Data()),
                          contentType: .commaSeparatedText,
                          defaultFilename: "Mood_Pulse_Mood_Export") { _ in }
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }
    
    private func scheduleDailyReminder() {
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
        
        let content = UNMutableNotificationContent()
        content.title = "How are you feeling today?"
        content.body = "Take a moment to log your mood in Mood Pulse."
        content.sound = .default
        
        let components = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        
        let request = UNNotificationRequest(identifier: "dailyMoodReminder",
                                            content: content,
                                            trigger: trigger)
        center.add(request)
    }
    
    private func generateCSV() -> Data {
        var csv = "Date,Emotion,Stamina,Humor,Focus,Anxiety\n"
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        
        for entry in entries.sorted(by: { $0.date > $1.date }) {
            csv += "\(formatter.string(from: entry.date)),\(entry.emotion),\(entry.stamina),\(entry.humor),\(entry.focus),\(entry.anxiety)\n"
        }
        return csv.data(using: .utf8) ?? Data()
    }
}


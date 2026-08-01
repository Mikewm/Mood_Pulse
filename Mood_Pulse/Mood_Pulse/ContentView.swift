//
//  Mood_Pulse
//
//  Created by Michael Murphy on 4/25/26.
//

import Foundation
import SwiftUI
import SwiftData
import UserNotifications
import Charts
// MARK: - Reusable Views

struct HeaderView: View {
    var body: some View {
        HStack {
            Image(systemName: "waveform.path.ecg")
                .font(.system(size: 42))
                .foregroundStyle(.purple)
                .symbolRenderingMode(.hierarchical)
            
            VStack(alignment: .leading) {
                Text("Mood Pulse")
                    .font(.largeTitle.bold())
                Text("Mental Insights")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.horizontal)
    }
}

struct FeatureTags: View {
    var body: some View {
        HStack(spacing: 8) {
            FeatureTag(title: "Mood Tracking", color: .orange)
            FeatureTag(title: "Focus Insights", color: .blue)
            FeatureTag(title: "Wellness Trends", color: .teal)
        }
        .padding(.horizontal)
    }
}

struct FeatureTag: View {
    let title: String
    let color: Color
    var body: some View {
        Text(title)
            .font(.caption.bold())
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(color.opacity(0.15))
            .foregroundStyle(color)
            .clipShape(Capsule())
    }
}

struct CardView<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.headline)
            content
        }
        .padding(24)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 28))
        . glassEffect() // Modern glass effect (iOS 18+)
        .shadow(radius: 12)
    }
}

struct SliderRow: View {
    let title: String
    @Binding var value: Double
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                Spacer()
                Text(String(format: "%.0f%%", value * 100))
                    .font(.subheadline.bold())
            }
            Slider(value: $value, in: 0...1)
                .tint(color)
        }
    }
}

struct MetricRow: View {
    let name: String
    let value: Int
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(name).font(.subheadline)
                Spacer()
                Text("\(value)%").font(.subheadline.bold())
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.blue.opacity(0.2))
                    Capsule()
                        .fill(LinearGradient(colors: [color.opacity(0.7), color], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * CGFloat(value) / 100)
                }
            }
            .frame(height: 8)
        }
    }
}

struct MoodBar: View {
    let emoji: String
    let label: String
    let value: Int
    let total: Int
    
    var body: some View {
        VStack {
            Text(emoji).font(.title)
            Text("\(value)").font(.caption.bold())
            Text(label).font(.caption2).foregroundStyle(.secondary)
        }
    }
}





// MARK: - Main ContentView with Bottom Tab Bar
struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeTab()
                .tabItem {
                    Label("Today", systemImage: "house.fill")
                }
                .tag(0)
            
            HistoryTab()
                .tabItem {
                    Label("History", systemImage: "chart.bar.fill")
                }
                .tag(1)
            
            TrendsTab()
                .tabItem {
                    Label("Trends", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(2)
            
            SettingsTab()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(3)
        }
        .tint(.purple)
    }
}


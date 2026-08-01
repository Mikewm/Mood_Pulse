//
//  WatchMetric.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI

struct WatchMetric: View {
    let name: String
    let value: String
    let color: Color
    var body: some View {
        HStack {
            Text(name).foregroundStyle(.white.opacity(0.8))
            Spacer()
            Text(value).font(.headline.bold()).foregroundStyle(color)
        }
    }
}

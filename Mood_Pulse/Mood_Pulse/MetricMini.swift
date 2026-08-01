//
//  MetricMini.swift
//  Mind Pulse
//
//  Created by Michael Murphy on 4/30/26.
//
import SwiftUI

struct MetricMini: View {
    let name: String
    let value: Int
    var body: some View {
        VStack {
            Text("\(value)%").font(.caption.bold())
            Text(name)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

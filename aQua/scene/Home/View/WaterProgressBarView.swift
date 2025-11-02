//
//  WaterProgressBarView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

struct WaterProgressBarView: View {
    var currentAmount: Int
    var goalAmount: Int
    
    var progress: Double {
        Double(currentAmount) / Double(goalAmount)
    }
    
    var body: some View {
        // ZStack, Circle, VStack, etc. - o mesmo código que te enviei antes
        VStack(spacing: 16) {
            ZStack {
                Circle().stroke(Color.blue.opacity(0.3), lineWidth: 10)
                Circle().trim(from: 0, to: CGFloat(min(progress, 1.0))).stroke(
                    LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.blue]), startPoint: .topLeading, endPoint: .bottomTrailing),
                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                ).rotationEffect(.degrees(-90))
                
                Image(systemName: "drop.fill") // Substitua por sua gota
                    .resizable().scaledToFit().frame(width: 80, height: 80).foregroundColor(Color.blue.opacity(0.7))
                
                VStack {
                    Text("\(currentAmount) ml").font(.largeTitle).fontWeight(.bold)
                    Text("de \(goalAmount) ml").font(.subheadline).foregroundColor(.secondary)
                }
            }
            .frame(width: 200, height: 200)
            
            HStack(spacing: 8) {
                Image(systemName: "drop.fill").font(.caption).foregroundColor(Color.blue)
                Text("\(Int(progress * 100))% da meta").font(.subheadline).foregroundColor(.secondary)
            }
            .padding(.vertical, 8).padding(.horizontal, 12).background(Capsule().fill(Color.blue.opacity(0.1)))
        }
    }
}


#Preview {
    WaterProgressBarView(currentAmount: 1200, goalAmount: 2000)
}

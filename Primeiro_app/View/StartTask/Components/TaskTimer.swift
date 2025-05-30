//
//  TaskTimer.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI
import Foundation

struct TaskTimer: View {
    let taskDuration: TimeInterval
    var isRunning: Bool
    var onFinished: () -> Void

    @State private var remainingTime: TimeInterval = 0
    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State private var finished = false

    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var body: some View {
        ZStack {
            ZStack {
                Circle()
                    .stroke(Color.customGreen, lineWidth: 8)
                    .frame(width: 250, height: 250)

                Text(formatTime(remainingTime))
                    .font(.title)
                    .foregroundColor(.white)
            }
            .padding(.bottom, 32)
        }
        .onAppear {
            remainingTime = min(taskDuration, 900)
        }
        .onReceive(timer) { _ in
            guard isRunning, !finished else { return }

            if remainingTime > 0 {
                remainingTime -= 1
            } else {
                finished = true
                onFinished()
            }
        }
    }
}

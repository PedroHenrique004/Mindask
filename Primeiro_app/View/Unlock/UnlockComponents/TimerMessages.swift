//
//  TimerMessages.swift
//  MindAsk
//
//  Created by Pedro Santos on 31/05/25.
//

import SwiftUI

struct TimerMessages: View {
    let messages = [
        "Esqueça o que está fazendo",
        "Tome um copo de água",
        "Troque de ambiente",
        "Escute uma música",
        "Apenas relaxe"
    ]

    var remainingTime: TimeInterval

    @State private var previousMessage: String = ""
    @State private var showMessage = true

    var currentMessage: String {
        let totalMessages = messages.count
        let secondsPerMessage = 90.0
        let index = Int((600.0 - remainingTime) / secondsPerMessage)
        return index < totalMessages - 1 ? messages[index] : messages.last!
    }

    var body: some View {
        ZStack {
            if showMessage {
                Text(currentMessage)
                    .foregroundStyle(.white)
                    .font(.title3)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .transition(.opacity.combined(with: .scale))
            }
        }
        .padding(.top, 32)
        .onChange(of: currentMessage) { newMessage in
            if newMessage != previousMessage {
                withAnimation(.easeOut(duration: 0.3)) {
                    showMessage = false
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    previousMessage = newMessage
                    withAnimation(.easeIn(duration: 0.3)) {
                        showMessage = true
                    }
                }
            }
        }
        .onAppear {
            previousMessage = currentMessage
        }
    }
}

#Preview {
    TimerMessages(remainingTime: 600)
}

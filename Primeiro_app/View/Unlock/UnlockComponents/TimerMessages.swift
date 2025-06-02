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

    @State private var currentIndex = 0
    @State private var showMessage = true
    @State private var timer = Timer.publish(every: 10, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            if showMessage {
                Text(messages[currentIndex])
                    .foregroundStyle(.white)
                    .font(.title3)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .transition(.opacity.combined(with: .scale))
            }
        }
        .padding(.top, 32)
        .onReceive(timer) { _ in
            withAnimation(.easeOut(duration: 0.3)) {
                showMessage = false
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                currentIndex = (currentIndex + 1) % messages.count
                withAnimation(.easeIn(duration: 0.3)) {
                    showMessage = true
                }
            }
        }
    }
}

#Preview {
    TimerMessages()
}

import SwiftUI

struct TimerMessages: View {
    let messages = [
        NSLocalizedString("timer_message_1", comment: ""),
        NSLocalizedString("timer_message_2", comment: ""),
        NSLocalizedString("timer_message_3", comment: ""),
        NSLocalizedString("timer_message_4", comment: ""),
        NSLocalizedString("timer_message_5", comment: "")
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

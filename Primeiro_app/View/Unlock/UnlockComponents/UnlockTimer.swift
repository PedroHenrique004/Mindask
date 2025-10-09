import SwiftUI

struct UnlockTimer: View {
    @State private var remainingTime: TimeInterval = 600
    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State private var isRunning = false
    @State private var finished = false

    @State private var circleScale: CGFloat = 0.0
    @State private var showContent = false
    @State private var askedToUnlock = false
    @State private var showFinalMessage = false

    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                
                if isRunning && !showFinalMessage {
                    Text(NSLocalizedString("follow_instructions", comment: ""))
                        .font(.caption)
                        .foregroundStyle(.white)
                        .padding(.bottom, 8)
                }
                  
                if isRunning && !showFinalMessage {
                    TimerMessages()
                        .transition(.opacity.combined(with: .scale))
                        .animation(.easeInOut(duration: 0.8), value: isRunning)
                } else {
                    Spacer().frame(height: 60)
                }

                Spacer()

                ZStack {
                    Circle()
                        .stroke(Color.customGreen, lineWidth: 8)
                        .frame(width: 300, height: 300)
                        .scaleEffect(circleScale)
                        .animation(.easeOut(duration: 1.5), value: circleScale)

                    Group {
                        if showFinalMessage {
                            VStack(spacing: 4) {
                                Text(NSLocalizedString("first_step_line1", comment: ""))
                                Text(NSLocalizedString("first_step_line2", comment: ""))
                            }
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .transition(.opacity.combined(with: .scale))
                        } else if showContent && !askedToUnlock {
                            Text(NSLocalizedString("feeling_stuck", comment: ""))
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .transition(.opacity.combined(with: .scale))
                        } else if askedToUnlock && !isRunning {
                            Text(NSLocalizedString("start_unlock_mode", comment: ""))
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .transition(.opacity.combined(with: .scale))
                        } else if isRunning {
                            Text(formatTime(remainingTime))
                                .font(.largeTitle)
                                .foregroundColor(.white)
                                .monospacedDigit()
                                .transition(.opacity.combined(with: .scale))
                        }
                    }
                    .animation(.easeInOut(duration: 0.5), value: showContent)
                    .animation(.easeInOut(duration: 0.5), value: askedToUnlock)
                    .animation(.easeInOut(duration: 0.5), value: showFinalMessage)
                }

                Spacer()

                if showContent && !askedToUnlock && !showFinalMessage {
                    CustomButton(
                        buttonMensage: NSLocalizedString("yes", comment: ""),
                        action: {
                            withAnimation(.easeInOut(duration: 0.4)) {
                                askedToUnlock = true
                            }
                        },
                        color: Color.customGreen
                    )
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.easeInOut(duration: 0.4), value: askedToUnlock)
                }

                if askedToUnlock && !showFinalMessage {
                    VStack {
                        CustomButton(
                            buttonMensage: isRunning
                                ? NSLocalizedString("pause", comment: "")
                                : NSLocalizedString("start", comment: ""),
                            action: {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isRunning.toggle()
                                }
                            },
                            color: Color.customGreen
                        )
                        .padding(.bottom, -16)

                        CustomButton(
                            buttonMensage: NSLocalizedString("cancel", comment: ""),
                            action: {
                                withAnimation {
                                    isRunning = false
                                    remainingTime = 600
                                    finished = false
                                    showFinalMessage = false
                                }
                            },
                            color: Color.gray.opacity(0.6)
                        )
                    }
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                    .animation(.easeInOut(duration: 0.4), value: isRunning)
                }
            }
            .padding(.vertical)
        }
        .onAppear {
            circleScale = 0.0
            withAnimation(.easeOut(duration: 1.5)) {
                circleScale = 1.0
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeInOut(duration: 0.5)) {
                    showContent = true
                }
            }
        }
        .onReceive(timer) { _ in
            guard isRunning, !finished else { return }

            if remainingTime > 0 {
                remainingTime -= 1
            } else {
                finished = true
                isRunning = false
                withAnimation(.easeInOut(duration: 0.6)) {
                    showFinalMessage = true
                }
            }
        }
    }
}

#Preview {
    UnlockTimer()
}

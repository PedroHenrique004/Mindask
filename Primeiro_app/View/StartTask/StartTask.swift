import SwiftUI
import SwiftData

struct StartTask: View {
    var task: TaskModel
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var isTimerRunning = false
    @State private var showCongratsSheet = false

    var cappedDuration: TimeInterval {
        return min(task.duration, 900)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea(.all)

            VStack {
                Spacer()

                Message(taskDuration: task.duration)

                Text(task.name)
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.bottom, 16)

                Spacer()

                TaskTimer(
                    taskDuration: cappedDuration,
                    isRunning: isTimerRunning,
                    onFinished: {
                        task.done = true
                        try? modelContext.save()
                        showCongratsSheet = true
                    }
                )

                Spacer()

                Reminder(taskDuration: task.duration)

                CustomButton(
                    buttonMensage: isTimerRunning
                        ? NSLocalizedString("finish", comment: "")
                        : NSLocalizedString("start", comment: ""),
                    action: {
                        if isTimerRunning {
                            task.done = true
                            try? modelContext.save()
                            showCongratsSheet = true
                        } else {
                            isTimerRunning = true
                        }
                    },
                    color: Color.customGreen
                )
                .padding(.bottom, -24)
                .padding(.top, 24)

                CustomButton(
                    buttonMensage: NSLocalizedString("cancel", comment: ""),
                    action: { dismiss() },
                    color: Color.customGray
                )
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    dismiss()
                }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Voltar")
                    }
                    .foregroundColor(.white)
                }
            }
        }
        .sheet(isPresented: $showCongratsSheet) {
            VStack(spacing: 20) {
                Text("🎉 Parabéns! 🎉")
                    .font(.largeTitle)
                    .foregroundColor(.customGreen)

                Text("Você concluiu a tarefa com sucesso.")
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                CustomButton(
                    buttonMensage: "Fechar",
                    action: {
                        showCongratsSheet = false
                        dismiss()
                    },
                    color: .customGreen
                )
            }
            .padding()
            .background(Color.black)
            .presentationDetents([.fraction(0.3)])
        }
    }
}

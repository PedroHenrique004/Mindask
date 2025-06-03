import SwiftUI
import SwiftData

struct UndoneCard: View {
    
    var utils = TimeUtils()
    
    @Bindable var task: TaskModel
    @Binding var updateTrigger: UUID
    var isPast: Bool
    var referenceDate: Date

    @State private var showBlockedAlert = false
    @State private var showFinishAlert = false
    @State private var navigateToStartTask = false

    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                CardTitle(task: task, referenceDate: referenceDate, isPast: isPast)
                HStack {
                    Duration(task: task)
                    Spacer()

                    NavigationLink(destination: StartTask(task: task), isActive: $navigateToStartTask) {
                        Button {
                            if isPast {
                                showBlockedAlert = true
                            } else {
                                navigateToStartTask = true
                            }
                        } label: {
                            Image(systemName: "play.circle")
                                .font(.title2)
                                .foregroundColor(.white)
                        }
                        .padding(.trailing, 32)
                        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 4)
                    }
                    .navigationTitle("Tarefas")
                    .buttonStyle(PlainButtonStyle())
                    .alert("Finalização bloqueada", isPresented: $showBlockedAlert) {
                        Button("OK", role: .cancel) { }
                    } message: {
                        Text("Você não pode finalizar tarefas de dias anteriores.")
                    }
                    .alert("Você deseja finalizar essa tarefa?", isPresented: $showFinishAlert) {
                        Button("Confirmar", role: .destructive) {
                            task.done = true
                            updateTrigger = UUID()
                        }
                        Button("Cancelar", role: .cancel) {
                            showFinishAlert = false
                        }
                    } message: {
                        Text("Esta ação não poderá ser desfeita.")
                    }
                }
                .padding(16)
            }
            .frame(width: 361, height: 138)
            .background(task.isImportant ? Color.customGreen : Color.customGray)
            .cornerRadius(15)
            .padding(.bottom, 8)
        }
    }
}



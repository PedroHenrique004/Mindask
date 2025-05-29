import SwiftUI
import SwiftData
import UserNotifications

struct EditTask: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @Bindable var task: TaskModel

    @State private var taskName: String
    @State private var isImportant: Bool
    @State private var taskHour: Date
    @State private var duration: TimeInterval
    @State private var selectedGroup: GroupModel?
    @State private var showGroupView = false
    @State private var showCreateGroup = false
    @State private var showValidationAlert = false
    @State private var showDeleteAlert = false
    @State var isPresented: Bool = false

    var referenceDate: Date
    var utils = TimeUtils()

    init(task: TaskModel, referenceDate: Date) {
        self._task = Bindable(wrappedValue: task)
        self.referenceDate = referenceDate
        _taskName = State(initialValue: task.name)
        _isImportant = State(initialValue: task.isImportant)
        _taskHour = State(initialValue: task.hour)
        _duration = State(initialValue: task.duration)
        _selectedGroup = State(initialValue: task.group)
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        TaskName(taskName: $taskName)
                        Importance(isImportant: $isImportant)
                        TaskHour(horarioSelecionado: $taskHour)
                        TaskDuration(duration: $duration)

                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("Seus grupos")
                                    .foregroundStyle(.white)
                                    .fontWeight(.bold)
                                    .font(.title2)
                                    .padding(.bottom, 16)

                                Spacer()

                                Button {
                                    isPresented.toggle()
                                } label: {
                                    Image(systemName: "info.circle")
                                        .foregroundStyle(.white)
                                }
                            }
                            .padding(.horizontal, 24)

                            TaskGroup(
                                showGroupView: $showGroupView,
                                showAddTask: .constant(false),
                                selectedGroup: $selectedGroup
                            )
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 24)
                }
                .scrollDismissesKeyboard(.interactively)

                VStack(spacing: 12) {
                    Button(action: {
                        showGroupView = true
                    }) {
                        Text("ver meus grupos")
                            .underline()
                            .foregroundStyle(.white)
                            .font(.body)
                    }

                    CustomButton(buttonMensage: "Salvar Alterações") {
                        if isValidTask() {
                            task.name = taskName
                            task.isImportant = isImportant
                            task.duration = duration
                            task.group = selectedGroup

                            let calendar = Calendar.current
                            let dayComponents = calendar.dateComponents([.year, .month, .day], from: referenceDate)
                            let hourComponents = calendar.dateComponents([.hour, .minute], from: taskHour)

                            var fullComponents = DateComponents()
                            fullComponents.year = dayComponents.year
                            fullComponents.month = dayComponents.month
                            fullComponents.day = dayComponents.day
                            fullComponents.hour = hourComponents.hour
                            fullComponents.minute = hourComponents.minute

                            let updatedDate = calendar.date(from: fullComponents) ?? taskHour
                            task.hour = updatedDate

                            // ✅ Cancela notificação anterior
                            if let oldID = task.notificationID {
                                cancelTaskNotification(id: oldID)
                            }

                            // ✅ Gera nova notificação com novo horário
                            let newID = UUID().uuidString
                            task.notificationID = newID
                            taskNotification(for: updatedDate, name: task.name, id: newID)

                            dismiss()
                        } else {
                            showValidationAlert = true
                        }
                    }
                    .alert("Por favor, preencha todos os campos obrigatórios antes de salvar.", isPresented: $showValidationAlert) {
                        Button("OK", role: .cancel) { }
                    }
                }
                .padding()
            }

            CustomAlert(
                isPresented: $isPresented,
                iconName: "questionmark",
                message: "Grupos são uma forma de organizar suas tarefas que possuem padrões e se repetem com frequência na sua rotina.",
                closeButtonText: "Fechar",
                onClose: { }
            )
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack {
                    Button {
                        showDeleteAlert = true
                    } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(.white)
                            .font(.title3)
                            .fontWeight(.light)
                    }
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle")
                            .foregroundStyle(.white)
                            .fontWeight(.light)
                            .font(.title3)
                    }
                }
            }
            ToolbarItem(placement: .principal) {
                Text("Editar tarefa")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
            }
            ToolbarItem(placement: .navigationBarLeading) {
                Text("\(utils.formatDateDay(date: referenceDate))")
                    .font(.title3)
                    .fontWeight(.light)
                    .foregroundStyle(.white)
            }
        }
        .alert("Tem certeza que deseja excluir esta tarefa?", isPresented: $showDeleteAlert) {
            Button("Cancelar", role: .cancel) { }
            Button("Excluir", role: .destructive) {
                deleteTask()
            }
        }
        .sheet(isPresented: $showGroupView) {
            GroupView(
                showGroupView: $showGroupView,
                showAddTask: .constant(false),
                showCreateGroup: $showCreateGroup
            )
        }
    }

    private func deleteTask() {
        if let id = task.notificationID {
            cancelTaskNotification(id: id)
        }
        modelContext.delete(task)
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Erro ao deletar tarefa: \(error.localizedDescription)")
        }
    }

    private func isValidTask() -> Bool {
        return !taskName.trimmingCharacters(in: .whitespaces).isEmpty && duration > 0
    }
}

#Preview {
    let task = TaskModel(name: "Exemplo", hour: Date(), duration: 3600, isImportant: true, done: false)
    NavigationStack {
        EditTask(task: task, referenceDate: Date())
    }
}

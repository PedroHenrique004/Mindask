import SwiftUI
import SwiftData

struct NewTask: View {
    @Environment(\.modelContext) private var modelContext

    @Binding var showAddTask: Bool
    @State private var taskName: String = ""
    @State private var isImportant: Bool = false
    @State private var taskHour: Date = Date()
    @State private var duration: TimeInterval = 0
    @State private var selectedGroup: GroupModel? = nil
    @State private var showGroupView = false
    @State private var showCreateGroup = false
    @State private var showValidationAlert = false
    @State var isPresented: Bool

    var utils = TimeUtils()
    var referenceDate: Date = Date()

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
                                    .padding(.bottom, 8)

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
                                showAddTask: $showAddTask,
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

                    CustomButton(buttonMensage: "Salvar") {
                        if isValidTask() {
                            let calendar = Calendar.current
                            let today = calendar.startOfDay(for: Date())

                            if let group = selectedGroup {
                                for offset in 0..<7 {
                                    guard let futureDate = calendar.date(byAdding: .day, value: offset, to: today) else { continue }
                                    let weekday = calendar.component(.weekday, from: futureDate)

                                    if group.scheduledDays.contains(where: { utils.weekDayToInt($0) == weekday }) {
                                        let newTask = TaskModel(
                                            name: taskName,
                                            hour: taskHour,
                                            duration: duration,
                                            isImportant: isImportant,
                                            done: false,
                                            group: group,
                                            createdTo: futureDate
                                        )
                                        modelContext.insert(newTask)
                                    }
                                }
                            } else {
                                let singleTask = TaskModel(
                                    name: taskName,
                                    hour: taskHour,
                                    duration: duration,
                                    isImportant: isImportant,
                                    done: false,
                                    group: nil,
                                    createdTo: Date()
                                )
                                modelContext.insert(singleTask)
                            }

                            do {
                                try modelContext.save()
                            } catch {
                                print("Erro ao salvar a tarefa: \(error.localizedDescription)")
                            }

                            showAddTask = false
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
                onClose: { print("Fechou") }
            )
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showAddTask.toggle()
                } label: {
                    Image(systemName: "xmark.circle")
                        .foregroundStyle(.white)
                        .fontWeight(.light)
                        .font(.title3)
                }
            }
            ToolbarItem(placement: .principal) {
                Text("Adicionar tarefa")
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
        .sheet(isPresented: $showGroupView) {
            GroupView(
                showGroupView: $showGroupView,
                showAddTask: $showAddTask,
                showCreateGroup: $showCreateGroup
            )
        }
    }

    private func isValidTask() -> Bool {
        return !taskName.trimmingCharacters(in: .whitespaces).isEmpty && duration > 0
    }
}

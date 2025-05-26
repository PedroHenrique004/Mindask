//
//  EditTask.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 26/05/25.
//

import SwiftUI
import SwiftData

struct EditTask: View {
    @Environment(\.dismiss) private var dismiss

    @Bindable var task: TaskModel

    @State private var taskName: String
    @State private var isImportant: Bool
    @State private var taskHour: Date
    @State private var duration: TimeInterval
    @State private var selectedGroup: GroupModel?
    @State private var showGroupView = false
    @State private var showValidationAlert = false
    @State var isPresented: Bool = false

    init(task: TaskModel) {
        self._task = Bindable(wrappedValue: task)
        _taskName = State(initialValue: task.name)
        _isImportant = State(initialValue: task.isImportant)
        _taskHour = State(initialValue: task.hour)
        _duration = State(initialValue: task.duration)
        _selectedGroup = State(initialValue: task.group)
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black.edgesIgnoringSafeArea(.all)

            ScrollView {
                VStack {
                    VStack(alignment: .leading) {
                        TaskName(taskName: $taskName)

                        Importance(isImportant: $isImportant)

                        TaskHour(horarioSelecionado: $taskHour)

                        TaskDuration(duration: $duration)

                        VStack {
                            HStack {
                                Text("Seus grupos")
                                Spacer()
                                Button {
                                    isPresented.toggle()
                                } label: {
                                    Image(systemName: "info.circle")
                                }
                            }
                            .foregroundStyle(.white)
                            .padding(.horizontal, 24)
                            .fontWeight(.bold)
                            .font(.title2)

                            TaskGroup(showGroupView: $showGroupView, showAddTask: .constant(false), selectedGroup: $selectedGroup)
                        }
                    }
                    .padding(.top, 24)
                    .padding(.horizontal, 16)

                    Spacer()

                    CustomButton(buttonMensage: "Salvar Alterações") {
                        if isValidTask() {
                            task.name = taskName
                            task.isImportant = isImportant
                            task.hour = taskHour
                            task.duration = duration
                            task.group = selectedGroup
                            dismiss()
                        } else {
                            showValidationAlert = true
                        }
                    }
                    .alert("Por favor, preencha todos os campos obrigatórios antes de salvar.", isPresented: $showValidationAlert) {
                        Button("OK", role: .cancel) { }
                    }
                }
                .scrollDismissesKeyboard(.interactively) 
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
                    dismiss()
                } label: {
                    Image(systemName: "xmark.circle")
                        .foregroundStyle(.white)
                        .fontWeight(.light)
                        .font(.title3)
                }
            }

            ToolbarItem(placement: .principal) {
                Text("Editar tarefa")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
            }

            ToolbarItem(placement: .navigationBarLeading) {
                Text("15/05")
                    .font(.title3)
                    .fontWeight(.light)
                    .foregroundStyle(.white)
            }
        }
    }

    private func isValidTask() -> Bool {
        return !taskName.trimmingCharacters(in: .whitespaces).isEmpty && duration > 0
    }
}

#Preview {
    let task = TaskModel(name: "Exemplo", hour: Date(), duration: 3600, isImportant: true, done: false)
    NavigationStack {
        EditTask(task: task)
    }
}

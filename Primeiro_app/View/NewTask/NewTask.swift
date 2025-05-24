import SwiftUI

struct NewTask: View {
    @Binding var showAddTask: Bool

    @State private var taskName: String = ""
    @State private var isImportant: Bool = false
    @State private var taskHour: Date = Date()
    
    @State var isPresented: Bool
    
    @State private var showGroupView = false
    
    @State private var selectedGroup: GroupModel? = nil

    @State var taskValues = TaskModel(
        name: "",
        hour: Date(),
        duration: 0,
        isImportant: false,
        done: false,
        group: nil,
        id: UUID(),
        createdTo: Date()
    )


    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack {
                VStack(alignment: .leading) {
                    TaskName(taskName: $taskName)
                        .onChange(of: taskName) {
                            taskValues.name = taskName
                        }

                    Importance(isImportant: $isImportant)
                        .onChange(of: isImportant) {
                            taskValues.isImportant = isImportant
                        }

                    TaskHour(horarioSelecionado: $taskHour)
                        .onChange(of: taskHour) {
                            taskValues.hour = taskHour
                        }

                    TaskDuration(duration: $taskValues.duration)
                    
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

                        TaskGroup(showGroupView: $showGroupView, showAddTask: $showAddTask, selectedGroup: $selectedGroup)

                    }
                }
                .padding(.top, 24)
                .padding(.horizontal, 16)

                Spacer()

                CustomButton(buttonMensage: "Salvar") {
                    let novaTarefa = TaskModel(
                        name: taskName,
                        hour: taskHour,
                        duration: taskValues.duration,
                        isImportant: isImportant,
                        done: false,
                        group: selectedGroup,
                        id: UUID(),
                        createdTo: Date()
                    )
                    createTask(newTask: novaTarefa)
                    showAddTask = false
                }

            }
            
            CustomAlert(
                isPresented: $isPresented,
                iconName: "questionmark",
                message: "Grupos são uma forma de organizar suas tarefas que possuem padrões e se repetem com frequência na sua rotina.",
                closeButtonText: "Fechar",
                onClose: {
                    print("Fechou")
                }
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
                Text("15/05")
                    .font(.title3)
                    .fontWeight(.light)
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    @State var isPresented = false

    NavigationStack {
        NewTask(showAddTask: .constant(true), isPresented: isPresented)
    }
}

import SwiftUI
import SwiftData

struct NewTask: View {
    @Environment(\.modelContext) private var modelContext
    @Binding var showAddTask: Bool
    @State var isPresented: Bool
    var referenceDate: Date

    @State private var taskName: String = ""
    @State private var isImportant: Bool = false
    @State private var taskHour: Date = Date()
    @State private var duration: TimeInterval = 0
    @State private var selectedGroup: GroupModel? = nil
    @State private var showValidationAlert = false

    @State private var showGroupView = false
    @State private var showCreateGroup = false

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        
                        HStack {
                            Spacer()
                            Capsule()
                                .fill(Color.white.opacity(0.3))
                                .frame(width: 40, height: 5)
                                .padding(.top, 8)
                            Spacer()
                        }

                        
                        TaskName(taskName: $taskName)
                        Importance(isImportant: $isImportant)
                        TaskHour(horarioSelecionado: $taskHour)
                        TaskDuration(duration: $duration)

                        VStack(alignment: .leading) {
                            Text("Grupo")
                                .foregroundStyle(.white)
                                .font(.headline)
                                .padding(.leading, 24)
                                .padding(.bottom, 16)

                            TaskGroup(
                                showGroupView: $showGroupView,
                                showAddTask: $showAddTask,
                                selectedGroup: $selectedGroup
                            )
                        }
                    }
                    .padding()
                }

                Spacer()

                VStack(spacing: 8) {
                    Button(action: {
                        showGroupView = true
                    }) {
                        Text("Ver meus grupos")
                            .underline()
                            .foregroundColor(.white)
                            .font(.caption)
                    }

                    CustomButton(buttonMensage: "Criar tarefa", action: {
                        if taskName.trimmingCharacters(in: .whitespaces).isEmpty {
                            showValidationAlert = true
                            return
                        }

                        let calendar = Calendar.current
                        let dateComponents = calendar.dateComponents([.year, .month, .day], from: referenceDate)
                        let timeComponents = calendar.dateComponents([.hour, .minute], from: taskHour)

                        var fullDateComponents = DateComponents()
                        fullDateComponents.year = dateComponents.year
                        fullDateComponents.month = dateComponents.month
                        fullDateComponents.day = dateComponents.day
                        fullDateComponents.hour = timeComponents.hour
                        fullDateComponents.minute = timeComponents.minute

                        let finalDate = calendar.date(from: fullDateComponents) ?? referenceDate
                        let notificationID = UUID().uuidString

                        let newTask = TaskModel(
                            name: taskName,
                            hour: finalDate,
                            duration: duration,
                            isImportant: isImportant,
                            done: false,
                            group: selectedGroup,
                            createdTo: referenceDate,
                            notificationID: notificationID
                        )

                        modelContext.insert(newTask)
                        try? modelContext.save()
                        showAddTask = false

                        taskNotification(for: finalDate, name: taskName, id: notificationID)
                    }, color: Color.customGreen
                    )
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
                .background(Color.black.ignoresSafeArea(edges: .bottom))
            }

            if showValidationAlert {
                CustomAlert(
                    isPresented: $showValidationAlert,
                    iconName: "exclamationmark.triangle.fill",
                    message: "O nome da tarefa não pode estar vazio.",
                    closeButtonText: "OK",
                    onClose: {
                        showValidationAlert = false
                    }
                )
            }
        }
        .fullScreenCover(isPresented: $showGroupView) {
            GroupView(
                showGroupView: $showGroupView,
                showAddTask: $showAddTask,
                showCreateGroup: $showCreateGroup
            )
        }
    }
}

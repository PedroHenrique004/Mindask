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
    @State private var alertMessage: String = ""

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
                        Text(NSLocalizedString("my_groups", comment: ""))
                            .underline()
                            .foregroundColor(.white)
                            .font(.caption)
                            .frame(height: 16, alignment: .center) 
                    }


                    CustomButton(buttonMensage: NSLocalizedString("create_task", comment: ""), action: {
                        if taskName.trimmingCharacters(in: .whitespaces).isEmpty {
                            alertMessage = NSLocalizedString("O nome da tarefa não pode estar vazio.", comment: "")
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
                        let now = Date()
                        let today = calendar.startOfDay(for: now)
                        let isSameDay = calendar.isDate(referenceDate, inSameDayAs: today)

                        if isSameDay && finalDate < now {
                            alertMessage = NSLocalizedString("Não é possível criar uma tarefa com horário anterior ao atual.", comment: "")
                            showValidationAlert = true
                            return
                        }

                        if let group = selectedGroup, group.repeatWeekly {
                            let startDate = referenceDate
                            let numberOfWeeks = 4

                            for weekOffset in 0..<numberOfWeeks {
                                for day in group.scheduledDays {
                                    if let targetDate = calendar.date(byAdding: .day, value: dayOffset(for: day, from: startDate, inWeek: weekOffset), to: startDate) {

                                        var dateTimeComponents = calendar.dateComponents([.year, .month, .day], from: targetDate)
                                        let time = calendar.dateComponents([.hour, .minute], from: taskHour)
                                        dateTimeComponents.hour = time.hour
                                        dateTimeComponents.minute = time.minute

                                        let scheduledDate = calendar.date(from: dateTimeComponents) ?? targetDate
                                        let notificationID = UUID().uuidString

                                        let task = TaskModel(
                                            name: taskName,
                                            hour: scheduledDate,
                                            duration: duration,
                                            isImportant: isImportant,
                                            done: false,
                                            group: group,
                                            createdTo: targetDate,
                                            notificationID: notificationID
                                        )

                                        modelContext.insert(task)
                                        taskNotification(for: scheduledDate, name: taskName, id: notificationID)
                                    }
                                }
                            }
                        } else {
                            let notificationID = UUID().uuidString
                            let task = TaskModel(
                                name: taskName,
                                hour: finalDate,
                                duration: duration,
                                isImportant: isImportant,
                                done: false,
                                group: selectedGroup,
                                createdTo: referenceDate,
                                notificationID: notificationID
                            )

                            modelContext.insert(task)
                            taskNotification(for: finalDate, name: taskName, id: notificationID)
                        }

                        try? modelContext.save()
                        showAddTask = false
                    }, color: Color.customGreen)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
                .background(Color.black.ignoresSafeArea(edges: .bottom))
            }
        }
        .alert(isPresented: $showValidationAlert) {
            Alert(
                title: Text("Erro"),
                message: Text(alertMessage),
                dismissButton: .default(Text("OK"))
            )
        }
        .fullScreenCover(isPresented: $showGroupView) {
            GroupView(
                showGroupView: $showGroupView,
                showAddTask: $showAddTask,
                showCreateGroup: $showCreateGroup
            )
        }
    }

    private func dayOffset(for day: WeekDay, from base: Date, inWeek weekOffset: Int) -> Int {
        let calendar = Calendar.current
        let baseWeekday = calendar.component(.weekday, from: base)
        let targetWeekday = dayToCalendarWeekday(day)
        let daysToAdd = (targetWeekday - baseWeekday + 7) % 7 + (weekOffset * 7)
        return daysToAdd
    }

    private func dayToCalendarWeekday(_ day: WeekDay) -> Int {
        switch day {
        case .sunday: return 1
        case .monday: return 2
        case .tuesday: return 3
        case .wednesday: return 4
        case .thursday: return 5
        case .friday: return 6
        case .saturday: return 7
        }
    }
}

import Foundation
import SwiftData

struct TimeUtils {

    static var formattedCurrentDate: String {
        let calendar = Calendar.current
        let day = calendar.component(.day, from: Date())
        let month = calendar.component(.month, from: Date())
        return String(format: "%02d/%02d", day, month)
    }

    static var currentDayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: Date())
    }

    func formatDayOfWeek(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: date)
    }

    func formatDate(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }

    func formatDateDay(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM"
        return formatter.string(from: date)
    }

    func secondsToHoursMinutesSeconds(_ seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, remainingSeconds)
    }

    func weekDayToInt(_ weekDay: WeekDay) -> Int {
        switch weekDay {
        case .sunday: return 1
        case .monday: return 2
        case .tuesday: return 3
        case .wednesday: return 4
        case .thursday: return 5
        case .friday: return 6
        case .saturday: return 7
        }
    }

    func generateWeeklyTasksIfNeeded(modelContext: ModelContext) {
        let calendar = Calendar.current
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        let key = "tasks_created_for_\(startOfWeek)"

        guard !UserDefaults.standard.bool(forKey: key) else { return }

        do {
            let groups = try modelContext.fetch(FetchDescriptor<GroupModel>())

            for group in groups where group.repeatWeekly {
                let baseTask = group.tasks.sorted(by: { $0.createdTo > $1.createdTo }).first

                for offset in 0..<7 {
                    guard let targetDate = calendar.date(byAdding: .day, value: offset, to: startOfWeek) else { continue }
                    let weekday = calendar.component(.weekday, from: targetDate)

                    if group.scheduledDays.contains(where: { self.weekDayToInt($0) == weekday }) {
                        let exists = group.tasks.contains {
                            calendar.isDate($0.createdTo, inSameDayAs: targetDate)
                        }

                        if !exists {
                            let taskHour = baseTask?.hour ?? Date()
                            let hourComponents = calendar.dateComponents([.hour, .minute], from: taskHour)
                            var fullDateComponents = calendar.dateComponents([.year, .month, .day], from: targetDate)
                            fullDateComponents.hour = hourComponents.hour
                            fullDateComponents.minute = hourComponents.minute
                            let finalDate = calendar.date(from: fullDateComponents) ?? targetDate

                            let notificationID = UUID().uuidString

                            let task = TaskModel(
                                name: baseTask?.name ?? "Nova tarefa do grupo \(group.name)",
                                hour: finalDate,
                                duration: baseTask?.duration ?? 3600,
                                isImportant: baseTask?.isImportant ?? false,
                                done: false,
                                group: group,
                                createdTo: targetDate,
                                notificationID: notificationID
                            )

                            modelContext.insert(task)

                            if finalDate > Date() {
                                taskNotification(for: finalDate, name: task.name, id: notificationID)
                            }
                        }
                    }
                }
            }

            try modelContext.save()
            UserDefaults.standard.set(true, forKey: key)
        } catch {
            print("❌ Erro ao gerar tarefas semanais automaticamente: \(error)")
        }
    }

}

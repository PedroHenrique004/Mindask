import SwiftUI

struct CardTitle: View {
    var utils = TimeUtils()
    @Bindable var task: TaskModel
    var referenceDate: Date
    var isPast: Bool

    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    @State private var showEditTask = false
    @State private var showBlockedAlert = false

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("\(task.name) - \(hourString)")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .fontWeight(.semibold)

                Spacer()

                Button {
                    if isPast {
                        showBlockedAlert = true
                    } else {
                        showEditTask = true
                    }
                } label: {
                    Image(systemName: "pencil")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 4)

            Rectangle()
                .frame(height: 1)
                .foregroundColor(.white.opacity(0.3))
        }
        .sheet(isPresented: $showEditTask) {
            NavigationStack {
                EditTask(task: task, referenceDate: referenceDate)
            }
        }
        .alert("Edição bloqueada", isPresented: $showBlockedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Não é possível editar tarefas de dias anteriores.")
        }
    }
}

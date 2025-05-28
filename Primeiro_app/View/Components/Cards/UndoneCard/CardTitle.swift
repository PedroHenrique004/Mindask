import SwiftUI

struct CardTitle: View {
    var utils = TimeUtils()
    @Bindable var task: TaskModel

    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    @State private var showEditTask = false

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("\(task.name) - \(hourString)")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .fontWeight(.semibold)

                Spacer()

                Button(action: {
                    showEditTask = true
                }) {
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
                EditTask(task: task, referenceDate: task.createdTo)
            }
        }
    }
}

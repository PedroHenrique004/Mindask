import SwiftUI

struct TaskName: View {
    @Binding var taskName: String

    var body: some View {
        VStack(alignment: .leading) {
            Text("Nome: ")
                .foregroundColor(.white)
                .font(.title2)
                .padding(.leading, 24)

            ZStack(alignment: .leading) {
                TextField("", text: $taskName)
                    .foregroundColor(.white)
                    .font(.body)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white, lineWidth: 2)
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                if taskName.isEmpty {
                    Text("Escolha o nome da sua tarefa")
                        .foregroundColor(.customLightGray)
                        .padding(.leading, 32)
                        .padding(.top, -16)
                }
            }
        }
    }
}

#Preview {
    TaskNamePreviewWrapper()
}

struct TaskNamePreviewWrapper: View {
    @State var taskName = ""

    var body: some View {
        TaskName(taskName: $taskName)
    }
}

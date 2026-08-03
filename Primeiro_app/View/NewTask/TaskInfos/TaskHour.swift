import SwiftUI

struct TaskHour: View {
    @Binding var horarioSelecionado: Date

    var body: some View {
        HStack {
            Text("Horário:")
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.leading)

            Spacer()

            DatePicker("", selection: $horarioSelecionado, displayedComponents: .hourAndMinute)
                .labelsHidden()
                .colorScheme(.dark)
                .padding(.trailing)
                
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    @State var sampleDate = Date()
    TaskHour(horarioSelecionado: $sampleDate)
        .preferredColorScheme(.dark)
}

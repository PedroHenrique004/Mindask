import SwiftUI

struct TaskHour: View {
    @Binding var horarioSelecionado: Date

    var body: some View {
        HStack {
            Text("Horário:")
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.leading)

            DatePicker("", selection: $horarioSelecionado, displayedComponents: .hourAndMinute)
                .labelsHidden()
                .padding(8)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.black)
                )
                .colorScheme(.dark)
                .tint(.white)
                .padding(.horizontal)
                
        }
        .padding(.leading, 8)
        .background(Color.black)
    }
}

#Preview {
    @State var sampleDate = Date()
    TaskHour(horarioSelecionado: $sampleDate)
        .preferredColorScheme(.dark)
}

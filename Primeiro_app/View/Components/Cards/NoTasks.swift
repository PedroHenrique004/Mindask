import SwiftUI

struct NoTasks: View {
    
    var utils = TimeUtils()
    var referenceDate: Date
    var today: Date { Date() }

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 32) {
                Text(
                    Calendar.current.isDate(referenceDate, inSameDayAs: today)
                    ? "Nenhuma tarefa criada ainda para hoje!"
                    : "Nenhuma tarefa criada ainda no dia \(utils.formatDateDay(date: referenceDate))!"
                )
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
                
                Image("NoTask")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250, height: 250)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    NoTasks(referenceDate: Date())
}

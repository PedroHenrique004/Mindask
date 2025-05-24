import SwiftUI

struct CardTitle: View {
    
    var utils = TimeUtils()
    
    @Binding var task: TaskModel
    
    var hourString: String {
        utils.formatDate(date: task.hour)
    }
    
    var body: some View {
        HStack {
            Text("\(task.name) - \(hourString)")
                .foregroundStyle(.white)
                .font(.headline)
                .fontWeight(.semibold)
            
            Spacer()
            
            Image(systemName: "pencil")
                .foregroundStyle(.white)
                .font(.headline)
                .fontWeight(.semibold)
        }
        .padding([.top , .horizontal], 16)
        
        Rectangle()
            .frame(height: 1)
            .foregroundColor(.white.opacity(0.3))
    }
}

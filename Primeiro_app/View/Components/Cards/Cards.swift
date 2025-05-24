import SwiftUI

struct Cards: View {
    
    var utils = TimeUtils()
    
    @State var tasks = TaskModel.tasksMockUp
    @State private var updateTrigger = UUID()
    
    var referenceDate: Date

    var filteredTasks: [Binding<TaskModel>] {
        let date = Calendar.current.startOfDay(for: referenceDate)
        return $tasks.filter { Calendar.current.isDate($0.wrappedValue.createdTo, inSameDayAs: date) }
    }
    
    var body: some View {
        ZStack (){
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                
                if filteredTasks.isEmpty {
                    NoTasks(referenceDate: referenceDate)
                }

                else {
                    ForEach(filteredTasks, id: \.id) { $task in
                        if task.done {
                            DoneCard(task: $task)
                        }
                    }
                    
                    ForEach(filteredTasks, id: \.id) { $task in
                        if !task.done {
                            UndoneCard(task: $task, updateTrigger: $updateTrigger)
                        }
                    }
                }
            }
            .id(updateTrigger)
        }
    }
}

#Preview {
    Cards(referenceDate: Date())
}

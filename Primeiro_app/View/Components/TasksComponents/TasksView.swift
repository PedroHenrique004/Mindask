//
//  Tasks.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI
import SwiftData

struct TasksView: View {
    @Query var tasks: [TaskModel]

    var referenceDate: Date

    var filteredTasks: [TaskModel] {
        tasks.filter { Calendar.current.isDate($0.createdTo, inSameDayAs: referenceDate) }
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            ScrollView(.vertical, showsIndicators: true) {
                if !filteredTasks.isEmpty {
                    Cards(tasks: filteredTasks, referenceDate: referenceDate)
                } else {
                    NoTasks(referenceDate: referenceDate)
                }
            }
        }
    }
}

#Preview {
    TasksView(referenceDate: Date())
}

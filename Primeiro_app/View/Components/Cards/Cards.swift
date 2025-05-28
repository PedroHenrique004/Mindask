//
//  Cards.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Cards: View {
    
    var utils = TimeUtils()
    
    var tasks: [TaskModel]
    @State private var updateTrigger = UUID()
    
    var referenceDate: Date

    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                if tasks.isEmpty {
                    NoTasks(referenceDate: referenceDate)
                } else {
                    ForEach(tasks.filter { $0.done }, id: \.id) { task in
                        DoneCard(task: task)
                    }
                    
                    ForEach(tasks.filter { !$0.done }, id: \.id) { task in
                        UndoneCard(task: task, updateTrigger: $updateTrigger)
                    }
                }
            }
            .id(updateTrigger) 
        }
    }
}

#Preview {
    Cards(tasks: [], referenceDate: Date())
}

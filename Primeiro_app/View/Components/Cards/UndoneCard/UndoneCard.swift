//
//  UndoneCard.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct UndoneCard: View {
    
    var utils = TimeUtils()
    
    @Binding var task: TaskModel
    @Binding var updateTrigger: UUID
    
    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    var durationString: String {
        utils.secondsToHoursMinutesSeconds(Int(task.duration))
    }
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                CardTitle(task: $task)
                
                HStack {
                    Duration(task: $task) 
                    Spacer()
                    FinishButton(updateTrigger: $updateTrigger, task: $task)
                }
                .padding(16)
            }
            .frame(width: 361, height: 138)
            .background(task.isImportant ? Color.customGreen : Color.customGray)
            .cornerRadius(15)
            .padding(.bottom, 8)
        }
    }
}

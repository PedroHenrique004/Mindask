//
//  Duration.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct Duration: View {
    
    var utils = TimeUtils()
    
    @Binding var task: TaskModel
    
    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    var durationString: String {
        utils.secondsToHoursMinutesSeconds(Int(task.duration))
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: "timer")
                    .foregroundStyle(.white)
                    .font(.system(size: 24))
                
                Text("\(durationString)")
                    .foregroundStyle(.white)
                    .font(.system(size: 16))
            }
            .padding(.bottom, 10)
            
            if let group = task.group {
                Text("#\(group.name)")
                    .foregroundStyle(.white)
                    .fontWeight(.light)
                    .font(.system(size: 10))
            }
        }
    }
}

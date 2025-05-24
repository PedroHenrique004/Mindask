//
//  Button.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct FinishButton: View {
    
    var utils = TimeUtils()
    
    @Binding var updateTrigger: UUID
    @Binding var task: TaskModel
    
    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    var durationString: String {
        utils.secondsToHoursMinutesSeconds(Int(task.duration))
    }
    
    var body: some View {
        Button {
            task.done = true
            updateTrigger = UUID() // força a atualização da tela
            print("Foi")
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 120, height: 24)
                    .foregroundColor(task.isImportant ? Color.customDarkGreen : Color.black)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(style: StrokeStyle(lineWidth: 1))
                            .foregroundStyle(.white)
                    )
                    .padding(.vertical, 5)
                
                Text("Finalizar")
                    .foregroundStyle(.white)
                    .font(.system(size: 10))
            }
            .shadow(
                color: Color.black.opacity(0.3),
                radius: 4,
                x: 0,
                y: 4
            )
        }
    }
}

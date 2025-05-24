//
//  DoneCard.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 14/05/25.
//

import SwiftUI

struct DoneCard: View {
    
    var utils = TimeUtils()
    
    @Binding var task: TaskModel
    
    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("\(task.name) - \(hourString)")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .strikethrough(true)
                
                Spacer()
                
                Image(systemName: "checkmark.circle")
                    .foregroundStyle(task.done ? .white : .red)
                    .font(.headline)
                    .fontWeight(.semibold)
            }
            .padding(.horizontal, 16)
        }
        .frame(width: 361, height: 58)
        .background(task.isImportant ? Color.customGreen : Color.customGray)
        .cornerRadius(15)
        .padding(.bottom, 8)
    }
}

#Preview {
    DoneCard(task: .constant(
        TaskModel(
            name: "Exemplo",
            hour: Date(),
            duration: 1800,
            isImportant: true,
            done: true
        )
    ))
}


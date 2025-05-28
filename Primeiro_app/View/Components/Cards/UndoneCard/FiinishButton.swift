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
    @Bindable var task: TaskModel
    
    @State private var showFinishAlert = false

    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    var durationString: String {
        utils.secondsToHoursMinutesSeconds(Int(task.duration))
    }

    var body: some View {
        Button {
            showFinishAlert = true
            print("Foi")
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 120, height: 24)
                    .foregroundColor(task.isImportant ? Color.customDarkGreen : Color.customDarkGray)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(style: StrokeStyle(lineWidth: 1))
                            .foregroundStyle(.white.opacity(0.5))
                    )
                    .padding(.vertical, 5)

                Text("Finalizar")
                    .foregroundStyle(.white)
                    .font(.system(size: 10))
                    .fontWeight(.thin)
            }
            .shadow(
                color: Color.black.opacity(0.2),
                radius: 4,
                x: 0,
                y: 4
            )
        }
        .alert("Você deseja finalizar essa tarefa?", isPresented: $showFinishAlert) {
            Button("Confirmar", role: .destructive) {
                task.done = true
                updateTrigger = UUID()
            }
            Button("Cancelar", role: .cancel) {
                showFinishAlert = false
            }
        } message: {
            Text("Esta ação não poderá ser desfeita.")
        }
    }
}

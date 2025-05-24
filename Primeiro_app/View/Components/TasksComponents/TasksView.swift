//
//  Tasks.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI

struct TasksView: View {

    var referenceDate: Date

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            ScrollView(.vertical, showsIndicators: true) {
                if TaskModel.tasksMockUp.isEmpty == false {
                    Cards(referenceDate: referenceDate)
                } else {
                    Text("Você ainda não possui nenhuma tarefa criada!")
                        .foregroundStyle(.white)
                        .font(.caption)
                        .padding(.leading, 16)
                        .padding(.top, 16)
                }
            }
        }
    }
}

#Preview {
    TasksView(referenceDate: Date())
}

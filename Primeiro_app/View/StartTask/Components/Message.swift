////
////  Message.swift
////  Primeiro_app
////
////  Created by Pedro Santos on 30/05/25.
////
//
//import SwiftUI
//import SwiftData
//
//struct Message: View {
//    @Query var tasks: [TaskModel]
//    var taskID: UUID
//
//    var selectedTask: TaskModel? {
//        tasks.first { $0.id == taskID }
//    }
//
//    var body: some View {
//        ZStack {
//            Color.black.edgesIgnoringSafeArea(.all)
//
//            if let task = selectedTask {
//                if task.duration <= 15 {
//                    Text("Se prepare para:")
//                        .foregroundStyle(.white)
//                        .font(.title)
//                        .fontWeight(.bold)
//                } else {
//                    Text("Se organize para:")
//                        .foregroundStyle(.white)
//                        .font(.title)
//                        .fontWeight(.bold)
//                }
//            }
//        }
//    }
//}
//

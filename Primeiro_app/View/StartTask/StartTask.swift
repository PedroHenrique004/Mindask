////
////  StartTask.swift
////  Primeiro_app
////
////  Created by Pedro Santos on 30/05/25.
////
//
//import SwiftUI
//
//struct StartTask: View {
//    var task: TaskModel
//
//    var body: some View {
//        ZStack {
//            Color.black.edgesIgnoringSafeArea(.all)
//
//            VStack {
//                Message(taskID: task.id)
//
//                Spacer()
//
//                Text(task.name)
//                    .foregroundStyle(.white)
//                    .font(.title2)
//
//                Spacer()
//
//                Circle()
//                    .fill(Color.customGreen)
//                    .frame(width: 300, height: 300)
//
//                Spacer()
//
//                VStack {
//                    Text("Lembre-se:")
//                        .foregroundStyle(.white)
//                        .font(.title3)
//                        .padding(.bottom, 16)
//
//                    Text("Toda tarefa é importante")
//                        .foregroundStyle(.white)
//                        .font(.title3)
//                        .fontWeight(.bold)
//                }
//
//                CustomButton(
//                    buttonMensage: "Iniciar",
//                    action: { savar() },
//                    color: Color.customGreen
//                )
//                .padding(.bottom, -24)
//                .padding(.top, 24)
//
//                CustomButton(
//                    buttonMensage: "Cancelar",
//                    action: { savar() },
//                    color: Color.customGray
//                )
//            }
//        }
//    }
//}
//
//
//

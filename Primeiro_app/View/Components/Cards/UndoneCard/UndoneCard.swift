//
//  Card.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct UndoneCard: View {
    
//    @Binding var tasks : [TaskModel]
    
    var utils = TimeUtils()
    
    @Binding var task : TaskModel
    @Binding var gambiarra: Bool
    
//    var taskName: String
//    var taskHour: String
//    var taskDuration: String
//    var taskGroup: String
//    var taskImportance: Bool
//    @Binding var isDone: Bool
    
    
    var hourString: String {
        utils.formatDate(date: task.hour)
    }

    var durationString: String {
        utils.secondsToHoursMinutesSeconds(Int(task.duration))
    }

    
    var body: some View {
        
                
                VStack {
                    VStack(alignment: .leading){
            
                        HStack {
                            Text("\(task.name) - \(hourString)")
                                .foregroundStyle(.white)
                                .font(.headline)
                                .fontWeight(.semibold)
                            
                            Spacer()
                            
                            Image(systemName: "pencil")
                                .foregroundStyle(.white)
                                .font(.headline)
                                .fontWeight(.semibold)
                        }
                        .padding([.top , .horizontal], 16)
                        
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.white.opacity(0.3))

                        
                        
                        HStack{
                            
                            VStack(alignment: .leading) {
                                HStack{
                                    Image(systemName: "timer")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 24))
                                    
                                    Text("\(durationString)")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 16))

                                }
                                .padding(.bottom, 10)
                                
                                
                                if let group = task.group, !group.isEmpty {
                                    Text("#\(group)")
                                        .foregroundStyle(.white)
                                        .fontWeight(.light)
                                        .font(.system(size: 10))
                                }



                            }
                            
                            Spacer()
                            
                            Button {
                                task.done = true
                                gambiarra.toggle()
                                gambiarra.toggle()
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
                        .padding(16)
                        
                    }
                    .frame(width: 361, height: 138)
                    .background(task.isImportant ? Color.customGreen : Color.customGray)
                    .cornerRadius(15)
                }
            }
}



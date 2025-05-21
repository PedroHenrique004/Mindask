//
//  Card.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct UndoneCard: View {
    
    var tasks = TaskModel.tasks
    
    var utils = TimeUtils()
    
    var body: some View {
        
            ZStack {
                Color.black
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    VStack(alignment: .leading){
            
                        HStack {
                            Text("\(tasks[0].name) - \(TimeUtils().formatDate(date: tasks[0].hour))")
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
                                    
                                    Text("\(TimeUtils().secondsToHoursMinutesSeconds(Int(tasks[1].duration)))")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 16))

                                }
                                .padding(.bottom, 10)
                                
                                
                                tasks[0].group != ""
                                ? Text("#\(tasks[0].group ?? "")")
                                    .foregroundStyle(.white)
                                    .fontWeight(.light)
                                    .font(.system(size: 10))
                                : Text("")


                            }
                            
                            Spacer()
                            
                            Button {
                                
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 10)
                                        .frame(width: 120, height: 24)
                                        .foregroundColor(tasks[0].isImportant ? Color.customDarkGreen : Color.black)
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
                                .onTapGesture {
                                    print("Finalizada")
                                }

                                
                                
                                
                            }

                            
                        }
                        .padding(16)
                        
                    }
                    .frame(width: 361, height: 138)
                    .background(tasks[0].isImportant ? Color.customGreen : Color.customGray)
                    .cornerRadius(15)
                }
            }
        
    }
}

#Preview {
    UndoneCard()
}

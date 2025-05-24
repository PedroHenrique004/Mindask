//
//  GroupDays.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 23/05/25.
//

import SwiftUI

struct GroupDays: View {
    
    @Binding var scheduledDays: [WeekDay]
    
    var body: some View {
        
            
            VStack (alignment: .leading) {
                
                Text("Programar tarefa:")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .padding(.leading, 24)
                    .padding(.bottom, 8)
                
                HStack {
                    ForEach(WeekDay.allCases, id: \.self) { day in
                        
                        Spacer()
                        
                        ZStack {
                            Circle()
                                .frame(width: 32, height: 32)
                                .foregroundColor(
                                    scheduledDays.contains(day) ?
                                    Color.customGreen : Color.customGray
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color.white, lineWidth: 1)
                                )
                            
                            Text(day.shortSymbol)
                                .foregroundStyle(.white)
                                .font(.caption)
                        }
                        .onTapGesture {
                            toggleDay(day)
                        }
                        
                        Spacer()
                    }
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 32)
            }
            .padding(.bottom, 24)
    }
    
    private func toggleDay(_ day: WeekDay) {
        if let index = scheduledDays.firstIndex(of: day) {
            scheduledDays.remove(at: index)
        } else {
            scheduledDays.append(day)
        }
    }
}

#Preview {
    GroupDaysPreviewWrapper()
}

struct GroupDaysPreviewWrapper: View {
    @State var scheduledDays: [WeekDay] = []
    
    var body: some View {
        GroupDays(scheduledDays: $scheduledDays)
    }
}

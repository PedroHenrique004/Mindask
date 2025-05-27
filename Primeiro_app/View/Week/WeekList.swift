//
//  Week.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI
import SwiftData

struct WeekList: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var reflections: [ReflectionModel]
    
    var utils = TimeUtils()
    
    let weekDays = ["Domingo", "Segunda-feira", "Terça-feira", "Quarta-feira", "Quinta-feira", "Sexta-feira", "Sábado"]
    
    var weekDates: [Date] {
        let calendar = Calendar.current
        let today = Date()
        let weekday = calendar.component(.weekday, from: today)
        let startOfWeek = calendar.date(byAdding: .day, value: -(weekday - 1), to: today) ?? today
        return (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: startOfWeek) }
    }
    
    func reflection(for date: Date) -> ReflectionModel? {
        let formattedDate = utils.formatDateDay(date: date)
        return reflections.first(where: { utils.formatDateDay(date: $0.createdTo) == formattedDate })
    }
    
    var body: some View {
        
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack(alignment: .leading, spacing: 16) {
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(Array(0..<7), id: \.self) { index in
                            let date = weekDates[index]
                            let today = Date()
                            
                            if date <= today {
                                AnyView(
                                    WeekCard(
                                        dayName: weekDays[index],
                                        date: utils.formatDateDay(date: date),
                                        reflection: reflection(for: date)
                                    )
                                )
                            } else {
                                AnyView(
                                    FutureDay(
                                        dayName: weekDays[index],
                                        date: utils.formatDateDay(date: date)
                                    )
                                )
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 32)
                }
                .foregroundStyle(.white)
            }
            .padding(.top, 32)
        }
    }
}

#Preview {
    WeekList()
}

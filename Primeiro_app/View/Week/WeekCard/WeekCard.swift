//
//  WeekCard.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 27/05/25.
//

import SwiftUI

struct WeekCard: View {
    
    var dayName: String
    var date: String  // formato: "dd/MM"
    var reflection: ReflectionModel?
    
    var utils = TimeUtils()
    
    var isToday: Bool {
        let today = utils.formatDateDay(date: Date())
        return date == today
    }
    
    var body: some View {
        
        VStack {
            
            CardName(dayName: dayName, date: date)
            
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.white.opacity(0.3))
            
            HStack {
                VStack(alignment: .leading) {
                    QuoteWeek(quote: reflection?.dailyPhrase)
                    StarsWeek(stars: reflection?.grade)
                }
                
                Spacer()
                
                Image(systemName: "hand.point.up.left")
            }
            .padding(.vertical, 24)
            
        }
        .padding(.horizontal, 24)
        .background(
            Rectangle()
                .fill(isToday ? Color.customGray : colorBasedOnGrade)
                .cornerRadius(15)
                .shadow(
                    color: isToday ? colorBasedOnGrade.opacity(0.6) : Color.clear,
                    radius: isToday ? 10 : 0,
                    x: 0,
                    y: 4
                )
        )
    }
    
    var colorBasedOnGrade: Color {
        if let grade = reflection?.grade {
            return grade >= 3 ? Color.customGreen : Color.customRed
        } else {
            return Color.customGray
        }
    }
}

#Preview {
    WeekCard(
        dayName: "Segunda-feira",
        date: TimeUtils().formatDateDay(date: Date()),
        reflection: ReflectionModel(
            dailyPhrase: "A vida é bela",
            grade: 4,
            reflection: "Foi um bom dia"
        )
    )
}

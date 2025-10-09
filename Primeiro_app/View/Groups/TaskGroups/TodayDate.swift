//
//  TodayDate.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct TodayDate: View {
    
    var referenceDate: Date
    var utils = TimeUtils()
    
    var body: some View {
        
        
        HStack {
            Text("\(utils.formatDayOfWeek(date: referenceDate)) - \(utils.formatDateDay(date: referenceDate))")
                .foregroundStyle(.white)
                .padding(.leading, 16)
        }
        .padding(.bottom, 24)
    }
}

#Preview {
    let calendar = Calendar.current
    var components = DateComponents()
    components.year = 2025
    components.month = 5
    components.day = 21
    let futureDate = calendar.date(from: components) ?? Date()
    
    return TodayDate(referenceDate: futureDate)
}

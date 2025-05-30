//
//  CalendarComponent.swift
//  MindAsk
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI

struct CalendarComponent: View {
    
    var weekDay: [WeekDay] = WeekDay.allCases

    
    var body: some View {
        
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        
    }
}

#Preview {
    CalendarComponent(weekDay: WeekDay.allCases)
}

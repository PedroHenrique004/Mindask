//
//  CalendarView.swift
//  MindAsk
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI
import SwiftData

struct CalendarView: View {
    
    @Query private var reflections: [ReflectionModel]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                Spacer()
                
                HStack {
                    Spacer()
                    Text("Calendário")
                        .foregroundStyle(.white)
                        .font(.title)
                    Spacer()
                }
                
                Spacer()
                
                CalendarComponent(reflections: reflections)
            
                
                
                Spacer()
            }
        }
    }
}

#Preview {
    CalendarView()
}

//
//  CalendarView.swift
//  MindAsk
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI

struct CalendarView: View {
    
    
    
    var body: some View {
        
        ZStack {
            
            
            VStack {
                
                HStack {
                    Spacer()
                    Text("Calendário")
                        .foregroundStyle(.white)
                        .font(.title)
                    Spacer()
                }
                
                Spacer()
                
                CalendarComponent()
            }
            
            
            
            
        }
    }
}

#Preview {
    CalendarView()
}

//
//  FutureDay.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 27/05/25.
//

import SwiftUI

struct FutureDay: View {
    
    var dayName: String
    var date: String
    
    var body: some View {
        
        VStack {
            
            CardName(dayName: dayName, date: date)
            
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 16)
        .background(
            Rectangle()
                .fill(Color.customGray)
                .cornerRadius(15)
        )
    }
}

#Preview {
    FutureDay(dayName: "Segunda-feira", date: "27/05")
}

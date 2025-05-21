//
//  TodayDate.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct TodayDate: View {
    
    var body: some View {
        
        HStack {
            
            Text("\(TimeUtils.currentDayString) - \(TimeUtils.formattedCurrentDate)")
                .foregroundStyle(.white)
                .padding(.leading, 16)
        }
        .padding(.bottom, 24)
        
    }
}

#Preview {
    TodayDate()
}

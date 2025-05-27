//
//  CardName.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 27/05/25.
//

import SwiftUI

struct CardName: View {
    
    var dayName: String
    var date: String
    
    var body: some View {
        
        HStack (alignment: .center) {
            Text(dayName)
            Spacer()
            Text(date)
        }
        .padding([.top])
       
    }
}

#Preview {
    CardName(dayName: "Terça-feira", date: "27/05")
}

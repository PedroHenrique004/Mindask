//
//  SwiftUIView.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 21/05/25.
//

import SwiftUI

struct NoTasks: View {
    
    var utils = TimeUtils()
    
    var referenceDate: Date

    var body: some View {
        
        ZStack (alignment: .leading) {
            Color.black.edgesIgnoringSafeArea(.all)
            
            if referenceDate == Date() {
                Text("Nenhuma tarefa criada ainda para hoje!")
                    .foregroundStyle(.white)
                    .padding(.leading, 24)
            } else {
                Text("Nenhuma tarefa criada ainda no dia \(utils.formatDateDay(date: referenceDate))!")
                    .foregroundStyle(.white)
                    .padding(.leading, 24)
            }
        }
    }
}


#Preview {
    NoTasks(referenceDate: Date())
}

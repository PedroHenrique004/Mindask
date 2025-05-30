//
//  Reminder.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI

struct Reminder: View {
    
    let taskDuration: TimeInterval
    
    var body: some View {
        
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Lembre-se:")
                    .foregroundStyle(.white)
                    .font(.title3)
                    .padding(.bottom, 8)

                if taskDuration >= 900 {
                    Text("O primeiro passo é o mais importante!")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .fontWeight(.bold)
                }
                else {
                    Text("Pequenas tarefas também são importantes!")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .fontWeight(.bold)
                }
            }
        }
        
    }
}


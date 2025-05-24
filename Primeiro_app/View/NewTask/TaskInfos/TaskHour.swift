//
//  TaskHour.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 16/05/25.
//

import SwiftUI

struct TaskHour: View {
    
    @Binding var horarioSelecionado: Date
    
    var body: some View {
        VStack {
            HStack {
                Text("Horário: ")
                    .foregroundStyle(.white)
                    .fontWeight(.bold)
                    .padding(.leading, 24)
                
                Group {
                    DatePicker("", selection: $horarioSelecionado, displayedComponents: .hourAndMinute)
                        .accentColor(Color.red)
                        .datePickerStyle(CompactDatePickerStyle())
                        .labelsHidden()
                        .padding()
                        .cornerRadius(10)
                }
                .colorInvert()
                .colorMultiply(Color.white)
            }
        }
    }
}

#Preview {
    @Previewable @State var sampleDate = Date()
    TaskHour(horarioSelecionado: $sampleDate)
}


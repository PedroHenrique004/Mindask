//
//  TaskName.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct TaskName: View {
    
    @Binding var taskName: String
    @State var nameLabel: String = ""
    
    var body: some View {
            
            VStack(alignment: .leading){
                
                Text("Nome:")
                    .foregroundStyle(.white)
                    .font(.title)
                    .padding(.leading, 24)
                    .padding(.bottom, -8)
                    .padding(.top, 16)
                
                ZStack (alignment: .leading) {
                    TextField("\(nameLabel)", text: $taskName )
                        .foregroundColor(.white)
                        .font(.body)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.white, lineWidth: 2)
                        )
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        .padding(.bottom, 16)
                    
                    if taskName.isEmpty {
                        Text("Resuma seu dia em uma frase")
                            .foregroundColor(.customLightGray)
                            .padding(.leading, 32)
                    }
                }
                
            }
        
    }
}

#Preview {
    TaskName(taskName: .constant("Teste"))
}

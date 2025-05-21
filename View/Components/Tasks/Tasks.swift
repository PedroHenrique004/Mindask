//
//  Tasks.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI

struct Tasks: View {
    
    @State var isTaks: Bool = false
    
    var body: some View {
       
        ZStack (alignment: .topLeading){
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            ScrollView{
                
                if isTaks {
                    Text("Tem tarefas")
                        .foregroundStyle(.white)
                        .font(.caption)
                        .padding(.leading, 16)
                }
                else {
                    Text("Você ainda não possui nenhuma tarefa criada!")
                        .foregroundStyle(.white)
                        .font(.caption)
                        .padding(.leading, 16)
                        .padding(.top, 16)
                }
            }
        }
        
    }
    
}

#Preview {
    Tasks()
}

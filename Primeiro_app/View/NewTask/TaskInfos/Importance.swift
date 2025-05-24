//
//  Importance.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct Importance: View {
    
    @Binding var isImportant: Bool 
    
    var body: some View {
        
        HStack {
            Rectangle()
                .fill(isImportant ? Color.customGreen : Color.black)
                .overlay(
                    Rectangle().stroke(Color.white, lineWidth: 1)
                )
                .frame(width: 16, height: 16)
                .padding(.trailing, 8)
                .padding(.leading, 24)
                .onTapGesture {
                    isImportant.toggle()
                }
            
            Text("Marcar como importante")
                .foregroundStyle(.white)
                .fontWeight(.bold)
        }
        .padding(.bottom, 32)
   
    }
}

#Preview {
    @Previewable @State var isImportant = false
    return Importance(isImportant: $isImportant)
}



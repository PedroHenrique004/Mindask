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
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Rectangle()
                .fill(isImportant ? Color.customGreen : Color.black)
                .overlay(
                    Rectangle().stroke(Color.white, lineWidth: 1)
                )
                .frame(width: 16, height: 16)
                .alignmentGuide(.firstTextBaseline) { d in d[.bottom] }
                .padding(.leading, 24)
                .onTapGesture {
                    isImportant.toggle()
                }
            
            Text("Marcar como importante")
                .foregroundStyle(.white)
                .fontWeight(.bold)
                .alignmentGuide(.firstTextBaseline) { d in d[.firstTextBaseline] }
                .padding(.bottom, -50)
        }
        .padding(.bottom, 32)
    }
}

#Preview {
    @Previewable @State var isImportant = false
    return Importance(isImportant: $isImportant)
}

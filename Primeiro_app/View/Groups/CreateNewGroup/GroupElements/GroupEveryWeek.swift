//
//  GroupEveryWeek.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 23/05/25.
//

import SwiftUI

struct GroupEveryWeek: View {
    
    @Binding var repeatEveryWeek: Bool
    
    var body: some View {
        
        HStack {
            
            Rectangle()
                .fill(repeatEveryWeek ? Color.customGreen : Color.black)
                .overlay(
                    Rectangle().stroke(Color.white, lineWidth: 1)
                )
                .frame(width: 16, height: 16)
                .padding(.trailing, 4)
                .onTapGesture {
                    repeatEveryWeek.toggle()
                }
            
            Text("A tarefa vai se repetir toda semana?")
                .foregroundStyle(.white)
                .fontWeight(.medium)
                .padding(.trailing, 32)
        }
        .padding(.bottom, 32)
    }
}

#Preview {
    GroupEveryWeekPreviewWrapper()
}

struct GroupEveryWeekPreviewWrapper: View {
    @State var repeatEveryWeek: Bool = false
    
    var body: some View {
        GroupEveryWeek(repeatEveryWeek: $repeatEveryWeek)
    }
}


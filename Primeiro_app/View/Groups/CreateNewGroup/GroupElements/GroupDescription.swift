//
//  GroupDescription.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 23/05/25.
//

import SwiftUI

struct GroupDescription: View {
    
    @Binding var groupDescriptionText: String
    
    var body: some View {
            
        VStack(alignment: .leading) {
            Text("Descrição: ")
                .foregroundColor(.white)
                .font(.title2)
                .padding(.leading, 24)
            
            ZStack(alignment: .leading) {
                TextField("", text: $groupDescriptionText)
                    .foregroundColor(.white)
                    .font(.body)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white, lineWidth: 2)
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)
                
                if groupDescriptionText.isEmpty {
                    Text("Descreva esse grupo")
                        .foregroundColor(.customLightGray)
                        .padding(.leading, 32)
                        .padding(.top, -16)
                }
            }
        }
    }
}

#Preview {
    GroupDescriptionPreviewWrapper()
}

struct GroupDescriptionPreviewWrapper: View {
    @State var groupDescriptionText = ""
    
    var body: some View {
        GroupDescription(groupDescriptionText: $groupDescriptionText)
    }
}

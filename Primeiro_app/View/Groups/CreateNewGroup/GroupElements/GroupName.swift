//
//  GroupName.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 23/05/25.
//

import SwiftUI

struct GroupName: View {
    
    @Binding var groupNameText: String
    
    var body: some View {
            
        VStack(alignment: .leading) {
            Text(NSLocalizedString("Nome: ", comment: "Label do campo nome do grupo"))
                .foregroundColor(.white)
                .font(.title2)
                .padding(.leading, 24)
            
            ZStack(alignment: .leading) {
                TextField("", text: $groupNameText)
                    .foregroundColor(.white)
                    .font(.body)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white, lineWidth: 2)
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)
                
                if groupNameText.isEmpty {
                    Text(NSLocalizedString("group_name_placeholder", comment: "Placeholder do campo nome do grupo"))
                        .foregroundColor(.customLightGray)
                        .padding(.leading, 32)
                        .padding(.top, -16)
                }
            }
        }

    }
}

#Preview {
    GroupNamePreviewWrapper()
}

struct GroupNamePreviewWrapper: View {
    @State var groupNameText = ""
    
    var body: some View {
        GroupName(groupNameText: $groupNameText)
    }
}


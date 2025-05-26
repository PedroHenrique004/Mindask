//
//  CreateLink.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 26/05/25.
//

import SwiftUI

struct CreateLink: View {
    
    @Binding var showCreateReflection: Bool
    
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
                Text("Ainda não refletiu sobre este dia.")
                    .foregroundColor(.white)
                    .font(.headline)
                
                Spacer()
                
                Button(action: {
                    showCreateReflection = true
                }) {
                    Text("Refletir sobre o dia")
                        .font(.headline)
                        .padding()
                        .background(Color.customGreen)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.bottom, 24)
            }
        }
    }
}

#Preview {
    @State var showCreateReflection = false
    return CreateLink(showCreateReflection: $showCreateReflection)
}

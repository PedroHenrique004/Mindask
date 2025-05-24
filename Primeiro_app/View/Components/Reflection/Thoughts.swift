//
//  Thoughts.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Thoughts: View {
    
    @Binding var dailyReflection: String
    
    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack(alignment: .leading) {
                Text("Reflita sobre o dia")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.leading, 16)
                    .padding(.bottom, 16)
                
                TextEditor(text: $dailyReflection)
                    .foregroundStyle(.white)
                    .scrollContentBackground(.hidden)
                    .background(.black)
                    .font(.body)
                    .padding(8)
                    .frame(height: 240)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.black)
                    )
                    .overlay(
                        ZStack(alignment: .topLeading) {
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.white, lineWidth: 2)
                            
                            if dailyReflection.isEmpty {
                                Text("O que você pensou hoje?")
                                    .foregroundColor(.customLightGray)
                                    .padding([.top, .leading], 16)
                            }
                        }
                    )
                    .padding(.horizontal, 16)
            }
        }
    }
}


#Preview {
    @State var reflection = "Refleti sobre o valor da gratidão."
    return Thoughts(dailyReflection: $reflection)
}


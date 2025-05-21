//
//  Reflection.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI

struct Reflection: View {
    
    @State var dayText: String = ""
    @State var dayReflection: String = ""

    
    var body: some View {
        ZStack (alignment: .topLeading){
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                ScrollView{
                    
                    VStack(alignment: .leading){
                        Text("Avalie seu dia")
                            .foregroundStyle(.white)
                            .font(.headline)
                            .padding(.leading, 16)
                            .padding(.top, 16)
                        
                        Stars_()
                        
                        Text("Frase do dia")
                            .foregroundStyle(.white)
                            .font(.headline)
                            .padding(.leading, 16)
                            .padding(.vertical, 16)
                        
                        
                        ZStack(alignment: .leading) {
                            if dayText.isEmpty {
                                Text("Resuma seu dia em uma frase")
                                    .foregroundColor(.customGray)
                                    .padding(.horizontal, 32)
                            }
                            
                            TextField("", text: $dayText)
                                .foregroundColor(.white)
                                .font(.body)
                                .padding()
                                .padding(.horizontal, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 50)
                                        .stroke(Color.white, lineWidth: 2)
                                        .padding(.horizontal, 16)
                                )
                        }
                        
                        Text("Reflexão sobre o dia")
                            .foregroundStyle(.white)
                            .font(.headline)
                            .padding(.leading, 16)
                            .padding(.vertical, 16)
                        
                        TextEditor(text: $dayReflection)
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
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                            .padding(.horizontal, 16)
                    }
                }
                
                CustomButton(buttonMensage: "Salvar")
            }
        }
    }
}

#Preview {
    Reflection()
}

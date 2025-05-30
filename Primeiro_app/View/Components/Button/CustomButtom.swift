//
//  Button.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

func savar(){
    print("Salvar")
}

struct CustomButton: View {
    var buttonMensage: String
    var action: () -> Void
    var color: Color

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            GeometryReader { geometry in
                VStack {
                    Button(action: {
                        action()  
                    }) {
                        Text(buttonMensage)
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: geometry.size.width * 0.5, height: 48)
                            .background(color)
                            .cornerRadius(12)
                            .padding(.horizontal, 24)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .background(Color.black)
        }
        .frame(height: 100)
    }
}


#Preview {
    CustomButton(buttonMensage: "Salvar", action: savar, color: Color.customGreen)
}


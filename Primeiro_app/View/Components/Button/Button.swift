//
//  Button.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct CustomButton: View {
    
    @State var buttonMensage: String
    
    var body: some View {
        
        ZStack{
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            GeometryReader { geometry in
                VStack {
                    Button(action: {
                        print("Botão pressionado!")
                    }) {
                        Text("\(buttonMensage)")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: geometry.size.width * 0.5, height: 48)
                            .background(Color.customGreen)
                            .cornerRadius(12)
                            .padding(.horizontal, 24)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black)
        }
        .frame(width: .infinity, height: 100)
    }
}

#Preview {
    CustomButton(buttonMensage: "Salvar")
}

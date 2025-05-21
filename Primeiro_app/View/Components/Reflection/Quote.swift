//
//  Quote.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Quote: View {
    
    @State var quote: String = ""
    
    var body: some View {
        
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
        
            VStack (alignment: .leading){
                Text("Frase do dia")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.leading, 16)
                    .padding(.vertical, 16)
                
                
                ZStack(alignment: .leading) {
                    if quote.isEmpty {
                        Text("Resuma seu dia em uma frase")
                            .foregroundColor(.customGray)
                            .padding(.horizontal, 32)
                    }
                    
                    TextField("", text: $quote)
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

            }
        }
    }
}

#Preview {
    Quote()
}

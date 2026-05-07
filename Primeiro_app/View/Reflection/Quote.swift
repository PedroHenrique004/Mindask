//
//  Quote.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Quote: View {
    
    @Binding var quote: String
    
    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)

            VStack(alignment: .leading) {
                Text("Frase do dia")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.leading, 16)
                    .padding(.top, 16)

                ZStack(alignment: .leading) {
                    TextField("", text: $quote)
                        .foregroundColor(.white)
                        .font(.body)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.white, lineWidth: 2)
                        )
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        .padding(.bottom, 16)

                    if quote.isEmpty {
                        Text("Resuma seu dia em uma frase")
                            .foregroundColor(.customLightGray)
                            .padding(.leading, 32)
                            .allowsHitTesting(false)
                    }
                }
                .padding(.bottom, 16)
            }
        }
    }
}

#Preview {
    @State var quote = "Hoje foi um dia incrível!"
    return Quote(quote: $quote)
}

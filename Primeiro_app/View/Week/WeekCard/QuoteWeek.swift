//
//  QuoteWeek.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 27/05/25.
//

import SwiftUI

struct QuoteWeek: View {
    
    var quote: String?  // Agora é opcional
    
    var body: some View {
        
        VStack(alignment: .leading) {
            Text("Frase do dia:")
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            Text(quote ?? "Nenhuma frase registrada para este dia.")
                .italic()
                .foregroundStyle(.white)
                .font(.caption)
        }
    }
}

#Preview {
    QuoteWeek(quote: nil)  
}

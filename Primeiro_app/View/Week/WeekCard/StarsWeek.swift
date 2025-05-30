//
//  StarsWeek.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 27/05/25.
//

import SwiftUI

struct StarsWeek: View {
    
    var stars: Int?
    
    var body: some View {
        
        HStack {
            if let stars = stars {
                ForEach(0..<stars, id: \.self) { _ in
                    Image(systemName: "star.fill")
                        .foregroundStyle(.white)
                }
            } else {
                Text("Sem avaliações")
                    .italic()
                    .foregroundStyle(.white)
                    .font(.caption)
            }
        }
        .padding(.top, 16)
    }
}

#Preview {
    StarsWeek(stars: 4)
}

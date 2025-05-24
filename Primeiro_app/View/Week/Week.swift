//
//  Week.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI

struct Week: View {
    
    
    var body: some View {
        
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            
            VStack {
                Text("Semana")
                    .font(.largeTitle)
                    .foregroundColor(.white)
            }
        }
        
    }
}

#Preview {
    Week()
}

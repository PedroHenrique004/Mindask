//
//  Reflection.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI

struct Reflection: View {
    
    @State private var grade: Int = 0
    @State private var dailyPhrase: String = ""
    @State private var reflectionText: String = ""
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                VStack(alignment: .leading) {
                    ScrollView(.vertical, showsIndicators: true) {
                        
                        Stars_(grade: $grade)
                        
                        Quote(quote: $dailyPhrase)
                        
                        Thoughts(dailyReflection: $reflectionText)
                    }
                }
                
                CustomButton(buttonMensage: "Salvar") {
                    let reflection = ReflectionModel(
                        dailyPhrase: dailyPhrase,
                        grade: grade,
                        reflection: reflectionText
                    )
                    print(reflection)
                }
            }
        }
    }
}

#Preview {
    Reflection()
}

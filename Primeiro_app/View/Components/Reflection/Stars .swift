//
//  Stars .swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Stars_: View {
    var body: some View {
        ZStack {
            
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack (alignment: .leading) {
                
                Text("Avalie seu dia")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.leading, 16)
                    .padding(.top, 16)
                
                HStack{
                    
                    
                    Spacer()
                    
                    Image(systemName: "star")
                        .resizable()
                        .foregroundStyle(.white)
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    Spacer()
                    
                    Image(systemName: "star")
                        .resizable()
                        .foregroundStyle(.white)
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    Spacer()
                    
                    Image(systemName: "star")
                        .resizable()
                        .foregroundStyle(.white)
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    Spacer()
                    
                    Image(systemName: "star")
                        .resizable()
                        .foregroundStyle(.white)
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    Spacer()
                    
                    Image(systemName: "star")
                        .resizable()
                        .foregroundStyle(.white)
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    Spacer()
                    
                }
                .padding(.vertical, 16)
            }
            
            
        }
    }
}

#Preview {
    Stars_()
}

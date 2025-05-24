//
//  Stars .swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Stars_: View {
    
    @Binding var grade: Int
    
    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack(alignment: .leading) {
                Text("Avalie seu dia")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.leading, 16)
                    .padding(.top, 16)
                
                HStack {
                    Spacer()
                    ForEach(0..<5, id: \.self) { index in
                        Image(systemName: index < grade ? "star.fill" : "star")
                            .resizable()
                            .foregroundStyle(.white)
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                            .onTapGesture {
                                grade = index + 1
                            }
                        Spacer()
                    }
                }
                .padding(.vertical, 16)
            }
        }
    }
}


#Preview {
    @State var grade = 3
    return Stars_(grade: $grade)
}

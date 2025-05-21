//
//  TaskGroups.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 16/05/25.
//

import SwiftUI

struct TaskGroup: View {
    
    var body: some View {
        
        HStack {
            
            Text("Seus grupos")
            
            Spacer()
            
            Button {
                
            } label: {
                Image(systemName: "info.circle")
            }

        }
        .foregroundStyle(.white)
        .padding(.horizontal, 24)
        .fontWeight(.bold)
        .font(.title2)
        
        
    }
}

#Preview {
    TaskGroup()
}

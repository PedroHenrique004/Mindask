//
//  CustomPicker.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 15/05/25.
//

import SwiftUI

struct CustomPicker: View {
    
    @Binding var activePage: String
    var pages: [String]
    
    var body: some View {
        ZStack(alignment: .top) {
            Color.black
            
            Picker(selection: $activePage, label: Text("Tarefas")) {
                ForEach(pages, id: \.self) { page in
                    Text(page)
                        .tag(page)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(16)
            .padding(.bottom, 32)
        }
        .frame(height: 44)
    }
}


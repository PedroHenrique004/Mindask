//
//  Message.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI
import SwiftData

struct Message: View {
    let taskDuration: TimeInterval

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                if taskDuration <= 900 {
                    Text("Se prepare para:")
                        .foregroundStyle(.white)
                        .font(.title)
                        .fontWeight(.bold)
                } else {
                    Text("Se organize para:")
                        .foregroundStyle(.white)
                        .font(.title)
                        .fontWeight(.bold)
                }
            }
        }
    }
}





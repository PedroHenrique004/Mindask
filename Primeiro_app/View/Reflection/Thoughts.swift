//
//  Thoughts.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import SwiftUI

struct Thoughts: View {
    @Binding var dailyReflection: String

    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)

            VStack(alignment: .leading) {
                Text("Reflita sobre o dia")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .padding(.leading, 16)
                    .padding(.bottom, 16)

                ZStack(alignment: .topLeading) {
                    TextEditor(text: $dailyReflection)
                        .foregroundStyle(.white)
                        .scrollContentBackground(.hidden)
                        .background(.black)
                        .font(.body)
                        .padding(12)
                        .frame(height: 240)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.white, lineWidth: 2)
                        )

                    if dailyReflection.isEmpty {
                        Text("O que você pensou hoje?")
                            .foregroundColor(.customLightGray)
                            .padding(.top, 20)
                            .padding(.leading, 16)
                            .allowsHitTesting(false)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }
}

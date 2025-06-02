//
//  CreateLink.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 26/05/25.
//

import SwiftUI

struct CreateLink: View {
    @Binding var showCreateReflection: Bool
    var referenceDate: Date
    @Bindable var reflection: ReflectionModel

    @State private var showAlert = false
    @State private var showTimePicker = false

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(spacing: 20) {
                Text("Ainda não refletiu sobre este dia.")
                    .foregroundColor(.white)
                    .font(.headline)

                Spacer()

                VStack(spacing: 12) {
                    Button {
                        showTimePicker.toggle()
                    } label: {
                        Text("Alterar horário da notificação")
                            .fontWeight(.light)
                            .font(.caption)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                            .padding(10)
                            .underline()
                    }

                    Button(action: {
                        if Calendar.current.isDateInToday(referenceDate) {
                            showCreateReflection = true
                        } else {
                            showAlert = true
                        }
                    }) {
                        Text("Refletir sobre o dia")
                            .font(.headline)
                            .padding()
                            .background(Color.customGreen)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.bottom, 24)
                    .alert("Só é possível refletir sobre o dia atual.", isPresented: $showAlert) {
                        Button("OK", role: .cancel) { }
                    }
                }
            }
        }
        .sheet(isPresented: $showTimePicker) {
            NotificationHour(
                selectedHour: Binding(
                    get: { reflection.notificationHour ?? Date() },
                    set: { reflection.notificationHour = $0 }
                ),
                reflectionID: reflection.id.uuidString,
                referenceDate: reflection.createdTo,
                onDismiss: {
                    showTimePicker = false
                }
            )
        }
    }
}

#Preview {
    @State var showCreateReflection = false
    CreateLink(
        showCreateReflection: $showCreateReflection,
        referenceDate: Date(),
        reflection: ReflectionModel(
            dailyPhrase: "",
            createdTo: Date(),
            grade: 3,
            reflection: "",
            notificationHour: Date()
        )
    )
}


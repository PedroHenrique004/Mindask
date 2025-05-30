//
//  CreateReflection.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 26/05/25.
//

import SwiftUI
import SwiftData

struct CreateReflection: View {

    @State private var dailyPhrase: String = ""
    @State private var grade: Int = 0
    @State private var reflectionText: String = ""

    @State private var showValidationAlert: Bool = false

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let referenceDate: Date
    @Binding var updateTrigger: UUID

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black
                .edgesIgnoringSafeArea(.all)

            VStack {
                if referenceDate > Date() {
                    Text("Não é possível refletir sobre um dia que ainda não passou.")
                        .foregroundColor(.white)
                        .font(.headline)
                        .padding()
                } else {
                    VStack(alignment: .leading) {
                        ScrollView(.vertical, showsIndicators: true) {
                            Stars_(grade: $grade)
                            Quote(quote: $dailyPhrase)
                            Thoughts(dailyReflection: $reflectionText)
                        }
                    }

                    CustomButton(
                        buttonMensage: "Salvar",
                        action: {
                            if isValidReflection() {
                                let newReflection = ReflectionModel(
                                    dailyPhrase: dailyPhrase,
                                    id: UUID(),
                                    createdTo: referenceDate,
                                    grade: grade,
                                    reflection: reflectionText,
                                    notificationHour: nil
                                )

                                modelContext.insert(newReflection)
                                try? modelContext.save()

                                reflectionNotification(
                                    for: newReflection.createdTo,
                                    at: newReflection.notificationHour ?? Date(),
                                    id: newReflection.id.uuidString
                                )

                                updateTrigger = UUID()
                                dismiss()
                            } else {
                                showValidationAlert = true
                            }
                        },
                        color: Color.customGreen
                    )
                    .alert("Por favor, preencha todos os campos antes de salvar.", isPresented: $showValidationAlert) {
                        Button("OK", role: .cancel) { }
                    }
                }
            }
        }
    }

    private func isValidReflection() -> Bool {
        return grade > 0 &&
               !dailyPhrase.trimmingCharacters(in: .whitespaces).isEmpty &&
               !reflectionText.trimmingCharacters(in: .whitespaces).isEmpty
    }
}

#Preview {
    CreateReflection(referenceDate: Date(), updateTrigger: .constant(UUID()))
}

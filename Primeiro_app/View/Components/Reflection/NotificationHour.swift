//
//  NotificationHour.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 29/05/25.
//

import SwiftUI

struct NotificationHour: View {
    @Binding var selectedHour: Date
    var reflectionID: String
    var referenceDate: Date
    var onDismiss: () -> Void

    @State private var tempHour: Date = Date()

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Escolha o horário da notificação")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.top, 16)

                DatePicker(
                    "21:00",
                    selection: $tempHour,
                    displayedComponents: .hourAndMinute
                )
                .datePickerStyle(.wheel)
                .labelsHidden()
                .colorScheme(.dark)
                .frame(maxHeight: 150)

                Spacer()

                CustomButton(
                    buttonMensage: "Concluído",
                    action: {
                        if tempHour != selectedHour {
                            selectedHour = tempHour
                            print("Horário alterado para: \(formattedTime(tempHour))")

                            reflectionNotification(
                                for: referenceDate,
                                at: tempHour,
                                id: reflectionID
                            )
                        } else {
                            print("Horário mantido: \(formattedTime(selectedHour))")
                        }

                        onDismiss()
                    },
                    color: Color.customGreen
                )

            }
            .padding(.horizontal)
        }
        .onAppear {
            let calendar = Calendar.current
            let defaultHour = calendar.date(bySettingHour: 21, minute: 0, second: 0, of: referenceDate)!
            tempHour = selectedHour < defaultHour ? defaultHour : selectedHour
        }
        .presentationDetents([.fraction(0.45)])
        .presentationDragIndicator(.visible)
    }

    private func formattedTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
}

#Preview {
    @State var date = {
        let calendar = Calendar.current
        return calendar.date(bySettingHour: 21, minute: 0, second: 0, of: Date())!
    }()

    return NotificationHour(
        selectedHour: $date,
        reflectionID: UUID().uuidString,
        referenceDate: Date(),
        onDismiss: {}
    )
}

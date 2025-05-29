//
//  RefNotifications.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 29/05/25.
//

import UserNotifications

func reflectionNotification(for date: Date, at hourDate: Date, id: String) {
    let content = UNMutableNotificationContent()
    content.title = "Reflexão do dia"
    content.body = "Hora de refletir sobre como foi seu dia!"
    content.sound = .defaultCritical
    content.badge = 1

    let calendar = Calendar.current
    let dateComponents = calendar.dateComponents([.year, .month, .day], from: date)
    let hourComponents = calendar.dateComponents([.hour, .minute], from: hourDate)

    var components = DateComponents()
    components.year = dateComponents.year
    components.month = dateComponents.month
    components.day = dateComponents.day
    components.hour = hourComponents.hour
    components.minute = hourComponents.minute

    let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)

    let request = UNNotificationRequest(identifier: id, content: content, trigger: trigger)

    UNUserNotificationCenter.current().add(request) { error in
        if let error = error {
            print("Erro ao agendar notificação: \(error)")
        } else {
            print("Notificação agendada para: \(components)")
        }
    }
}

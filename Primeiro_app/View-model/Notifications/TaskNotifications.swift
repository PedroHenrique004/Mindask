//
//  Notifications.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 29/05/25.
//

import UserNotifications

func taskNotification(for date: Date, name: String, id: String) {
    let now = Date()
    guard date > now else {
        print("Notificação não criada: \(name) está no passado (\(date))")
        return
    }

    let content = UNMutableNotificationContent()
    content.title = "\(name)"
    content.body = "Clique para iniciar essa tarefa"
    content.sound = .defaultCritical
    content.badge = 1

    let calendar = Calendar.current
    let components = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: date)
    
    let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
    
    let request = UNNotificationRequest(identifier: id, content: content, trigger: trigger)

    UNUserNotificationCenter.current().add(request) { error in
        
        if let error = error {
            print("Erro ao agendar notificação: \(error)")
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd/MM/yyyy HH:mm"
            formatter.timeZone = .current
            let localTime = formatter.string(from: date)

            print(" Notificação agendada: \(name) → \(localTime) (ID: \(id))")
        }
    }
}



func cancelTaskNotification(id: String) {
    UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id])
    print("Notificação com ID \(id) cancelada")
}


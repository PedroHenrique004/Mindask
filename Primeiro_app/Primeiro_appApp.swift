//
//  Primeiro_appApp.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 09/05/25.
//

import SwiftUI
import SwiftData

@main
struct Primeiro_appApp: App {
    
    
    init(){
        
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("Permissão concedida")
            } else {
                print("Permissão negada")
            }
        }

    }
    
    var body: some Scene {
        WindowGroup {
            TabBar()
        }
        .modelContainer(for: [GroupModel.self, TaskModel.self, ReflectionModel.self])
    }
}

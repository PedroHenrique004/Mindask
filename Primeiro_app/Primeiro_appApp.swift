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
    var body: some Scene {
        WindowGroup {
            TabBar()
        }
        .modelContainer(for: [GroupModel.self, TaskModel.self, ReflectionModel.self])
    }
}

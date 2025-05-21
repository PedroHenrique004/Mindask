//
//  Task.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import Foundation


class TaskModel: ObservableObject {
    
    @Published var name: String
    @Published var taskDescription: String
    @Published var hour: Date
    @Published var duration: TimeInterval
    @Published var isImportant: Bool
    @Published var done: Bool
    @Published var group: String?
    @Published var id: Int// UUID?
    @Published var createdAt: Date
    
    init(name: String, taskDescription: String, hour: Date, duration: TimeInterval, isImportant: Bool, done: Bool, group: String? = nil, id: Int, createdAt: Date = Date()) {
        self.name = name
        self.taskDescription = taskDescription

        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute], from: hour)
        self.hour = calendar.date(from: components) ?? hour

        self.duration = duration
        self.isImportant = isImportant
        self.done = done
        self.group = group
        self.id = id
        self.createdAt = createdAt
    }

    #if DEBUG
    static var tasks: [TaskModel] = [
        TaskModel(name: "Name teste", taskDescription: "Description Teste", hour: Date(), duration: 3600, isImportant: false, done: false, group: "Group Teste", id: 1, createdAt: Date())
    ]
    #endif
    
}


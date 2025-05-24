//
//  Task.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import Foundation

public class TaskModel: ObservableObject, Identifiable {
    @Published public var id: UUID
    @Published public var name: String
    @Published public var hour: Date
    @Published public var duration: TimeInterval
    @Published public var isImportant: Bool
    @Published public var done: Bool
    @Published public var group: GroupModel?
    @Published public var createdTo: Date

    public init(
        name: String,
        hour: Date,
        duration: TimeInterval,
        isImportant: Bool,
        done: Bool,
        group: GroupModel? = nil,
        id: UUID = UUID(),
        createdTo: Date = Date()
    ) {
        self.name = name
        let calendar = Calendar.current
        
        // Ajusta hour para manter apenas hora, minuto, segundo.
        let hourComponents = calendar.dateComponents([.hour, .minute, .second], from: hour)
        self.hour = calendar.date(from: hourComponents) ?? hour
        
        self.duration = duration
        self.isImportant = isImportant
        self.done = done
        self.group = group
        self.id = id

        // Ajusta createdTo para conter apenas dia, mês e ano.
        let dateComponents = calendar.dateComponents([.year, .month, .day], from: createdTo)
        self.createdTo = calendar.date(from: dateComponents) ?? createdTo
    }
}

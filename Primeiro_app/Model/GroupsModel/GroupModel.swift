//
//  GroupModel.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 20/05/25.
//

import Foundation

public class GroupModel: ObservableObject, Identifiable {
    @Published public var id: UUID
    @Published public var name: String
    @Published public var description: String
    @Published public var repeatWeekly: Bool
    @Published public var scheduledDays: [WeekDay]
    @Published public var tasks: [TaskModelMockUp]
    @Published public var createdAt: Date

    public init(
        name: String,
        description: String,
        repeatWeekly: Bool,
        scheduledDays: [WeekDay],
        tasks: [TaskModelMockUp] = [],
        id: UUID = UUID(),
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.repeatWeekly = repeatWeekly
        self.scheduledDays = scheduledDays
        self.tasks = tasks
        self.createdAt = createdAt
    }
}


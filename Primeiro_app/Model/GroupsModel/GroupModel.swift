//
//  GroupModel.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 20/05/25.
//

import Foundation
import SwiftData

@Model
public class GroupModel {
    @Attribute(.unique) public var id: UUID
    public var name: String
    public var details: String
    public var repeatWeekly: Bool
    public var scheduledDays: [WeekDay]
    
    @Relationship(deleteRule: .cascade)
    public var tasks: [TaskModel] = []

    public init(
        id: UUID = UUID(),
        name: String,
        details: String,
        repeatWeekly: Bool,
        scheduledDays: [WeekDay],
        tasks: [TaskModel] = []
    ) {
        self.id = id
        self.name = name
        self.details = details
        self.repeatWeekly = repeatWeekly
        self.scheduledDays = scheduledDays
        self.tasks = tasks
    }
}

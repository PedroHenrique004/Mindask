//
//  TaskModel.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import Foundation
import SwiftData

@Model
public class TaskModel {
    @Attribute(.unique) public var id: UUID
    public var name: String
    public var hour: Date
    public var duration: TimeInterval
    public var isImportant: Bool
    public var done: Bool
    public var createdTo: Date
    public var notificationID: String?

    @Relationship(inverse: \GroupModel.tasks)
    public var group: GroupModel?

    public init(
        id: UUID = UUID(),
        name: String,
        hour: Date,
        duration: TimeInterval,
        isImportant: Bool,
        done: Bool,
        group: GroupModel? = nil,
        createdTo: Date = Date(),
        notificationID: String? = nil
    ) {
        self.id = id
        self.name = name
        
        let calendar = Calendar.current
        let hourComponents = calendar.dateComponents([.hour, .minute, .second], from: hour)
        self.hour = calendar.date(from: hourComponents) ?? hour
        
        self.duration = duration
        self.isImportant = isImportant
        self.done = done
        self.group = group
        
        let dateComponents = calendar.dateComponents([.year, .month, .day], from: createdTo)
        self.createdTo = calendar.date(from: dateComponents) ?? createdTo
        self.notificationID = notificationID 
    }
}

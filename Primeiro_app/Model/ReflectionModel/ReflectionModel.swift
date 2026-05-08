//
//  ReflectionModel.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 26/05/25.
//

import Foundation
import SwiftData

@Model
public class ReflectionModel: Identifiable {
    @Attribute(.unique) public var id: UUID
    public var grade: Int
    public var dailyPhrase: String
    public var reflection: String
    public var notificationHour: Date? = nil
    public var createdTo: Date
    public var aiInsight: String? = nil

    public init(
        dailyPhrase: String,
        id: UUID = UUID(),
        createdTo: Date = Date(),
        grade: Int,
        reflection: String,
        notificationHour: Date? = nil,
        aiInsight: String? = nil
    ) {
        let calendar = Calendar.current
        let justDate = calendar.date(from: calendar.dateComponents([.year, .month, .day], from: createdTo)) ?? createdTo

        self.createdTo = justDate
        self.notificationHour = notificationHour ?? calendar.date(bySettingHour: 21, minute: 0, second: 0, of: justDate)!
        self.dailyPhrase = dailyPhrase
        self.id = id
        self.grade = grade
        self.reflection = reflection
        self.aiInsight = aiInsight
    }

    public var description: String {
        return """
        Nota: \(grade),
        Frase: "\(dailyPhrase)",
        Reflexão: "\(reflection)",
        Data: \(formattedDate)
        """
    }

    public var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: createdTo)
    }
}

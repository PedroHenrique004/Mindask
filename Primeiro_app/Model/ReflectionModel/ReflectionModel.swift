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
    public var createdTo: Date

    public init(
        dailyPhrase: String,
        id: UUID = UUID(),
        createdTo: Date = Date(),
        grade: Int,
        reflection: String
    ) {
        let calendar = Calendar.current
        self.dailyPhrase = dailyPhrase
        self.id = id
        self.grade = grade
        self.reflection = reflection

        let dateComponents = calendar.dateComponents([.year, .month, .day], from: createdTo)
        self.createdTo = calendar.date(from: dateComponents) ?? createdTo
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

//
//  ReflectionModel.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 21/05/25.
//

import Foundation

public class ReflectionModel: ObservableObject, Identifiable, CustomStringConvertible {
    
    @Published public var id: UUID
    @Published public var grade: Int
    @Published public var dailyPhrase: String
    @Published public var reflection: String
    @Published public var createdTo: Date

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
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: createdTo)
    }
}

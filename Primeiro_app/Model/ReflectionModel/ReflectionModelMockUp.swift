//
//  ReflectionModelMockUp.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 26/05/25.
//

import Foundation

#if DEBUG
extension ReflectionModel {
    public static var reflectionsMockUp: [ReflectionModel] {
        let calendar = Calendar.current
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"

        let today = dateFormatter.date(from: "26/05/2025")!
        let yesterday = dateFormatter.date(from: "25/05/2025")!
        let tomorrow = dateFormatter.date(from: "27/05/2025")!

        let reflectionYesterday = ReflectionModel(
            dailyPhrase: "Aprenda com o passado",
            id: UUID(),
            createdTo: yesterday,
            grade: 4,
            reflection: "Ontem foi um dia produtivo, consegui avançar nas tarefas e me sentir mais organizado."
        )

        let reflectionToday = ReflectionModel(
            dailyPhrase: "Viva o presente",
            id: UUID(),
            createdTo: today,
            grade: 5,
            reflection: "Hoje estou focado em manter a disciplina e aprender coisas novas."
        )

        let reflectionTomorrow = ReflectionModel(
            dailyPhrase: "Prepare-se para o futuro",
            id: UUID(),
            createdTo: tomorrow,
            grade: 0,
            reflection: "" // Reflexão vazia
        )

        return [reflectionYesterday, reflectionToday, reflectionTomorrow]
    }
}
#endif

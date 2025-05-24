//
//  TaskModelMockUp.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 20/05/25.
//

import Foundation

extension TaskModel {
    public static var tasksMockUp: [TaskModel] {
        
        let groupAcademia = GroupModel(
            name: "Academia",
            description: "Ir para a academia",
            repeatWeekly: true,
            scheduledDays: [.monday, .wednesday, .friday]
        )
        
        let groupDiarias = GroupModel(
            name: "Tarefas diárias",
            description: "Tarefas diárias",
            repeatWeekly: true,
            scheduledDays: [.monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday]
        )

        let calendar = Calendar.current
        let now = Date()
        let todayComponents = calendar.dateComponents([.year, .month, .day], from: now)
        
        // Criar Date para 19h
        var components19 = todayComponents
        components19.hour = 19
        components19.minute = 0
        components19.second = 0
        let dateAt19 = calendar.date(from: components19) ?? now

        // Criar Date para 20h
        var components20 = todayComponents
        components20.hour = 20
        components20.minute = 0
        components20.second = 0
        let dateAt20 = calendar.date(from: components20) ?? now

        // Criar Date apenas com dia, mês e ano para o createdTo
        let createdTo = calendar.date(from: todayComponents) ?? now

        // Criar Date para 22/05/2025
        var componentsTask3 = DateComponents()
        componentsTask3.year = 2025
        componentsTask3.month = 5
        componentsTask3.day = 22
        let createdToTask3 = calendar.date(from: componentsTask3) ?? now

        let task1 = TaskModel(
            name: "Ir para academia",
            hour: dateAt19,
            duration: 3600,
            isImportant: true,
            done: false,
            group: groupAcademia,
            createdTo: createdTo
        )

        let task2 = TaskModel(
            name: "Teste",
            hour: dateAt20,
            duration: 3600,
            isImportant: false,
            done: false,
            group: nil,
            createdTo: createdTo
        )
        
        let task3 = TaskModel(
            name: "Teste futuro",
            hour: dateAt20,
            duration: 3600,
            isImportant: false,
            done: false,
            group: groupAcademia,
            createdTo: createdToTask3
        )
        
        let task4
        = TaskModel(
            name: "Estudar",
            hour: dateAt20,
            duration: 3600,
            isImportant: false,
            done: false,
            group: groupAcademia,
            createdTo: createdToTask3
        )

        groupAcademia.tasks = [task1, task2, task3]

        return [task1, task2, task3]
    }
}

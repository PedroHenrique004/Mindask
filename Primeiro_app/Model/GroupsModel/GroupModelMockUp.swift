//
//  GroupModelMockUp.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 21/05/25.
//

import Foundation

#if DEBUG
struct GroupModelMockUp {
    
    static let groups: [GroupModel] = {
        
        let groupAcademia = GroupModel(
            name: "Academia",
            description: "Ir para a academia",
            repeatWeekly: true,
            scheduledDays: [.monday, .wednesday, .friday]
        )
        
        let groupTarefasDiarias = GroupModel(
            name: "Tarefas diárias",
            description: "Coisas que faço todo dia",
            repeatWeekly: true,
            scheduledDays: [.sunday, .monday, .tuesday, .wednesday, .thursday, .friday, .saturday]
        )
        
        let groupTeste = GroupModel(
            name: "Teste",
            description: "Grupo teste",
            repeatWeekly: false,
            scheduledDays: [.thursday]
        )
        
        return [groupAcademia, groupTarefasDiarias, groupTeste]
    }()
    
    static let tasks: [TaskModel] = {
        
        let groupAcademia = groups.first(where: { $0.name == "Academia" })!
        
        let task1 = TaskModel(
            name: "Treino peito",
            hour: Date(),
            duration: 3600,
            isImportant: true,
            done: false,
            group: groupAcademia
        )
        
        groupAcademia.tasks.append(task1)
        
        return [task1]
    }()
}
#endif

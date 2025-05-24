//
//  CreateGroup.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 23/05/25.
//

import SwiftUI

struct CreateGroup: View {
    
    @State private var groupNameText: String = ""
    @State private var groupDescriptionText: String = ""
    @State private var repeatWeekly: Bool = false
    @State private var scheduledDays: [WeekDay] = []
    
    @Binding var showCreateGroup: Bool
    @Binding var showGroupView: Bool
    
    func salvar() {
        guard !groupNameText.trimmingCharacters(in: .whitespaces).isEmpty else {
            print("Erro: O nome do grupo não pode estar vazio.")
            return
        }
        
        guard !groupDescriptionText.trimmingCharacters(in: .whitespaces).isEmpty else {
            print("Erro: A descrição do grupo não pode estar vazia.")
            return
        }
        
        let novoGrupo = GroupModel(
            name: groupNameText,
            description: groupDescriptionText,
            repeatWeekly: repeatWeekly,
            scheduledDays: scheduledDays
        )
        
        print(" Novo Grupo Criado:")
        print("Nome: \(novoGrupo.name)")
        print("Descrição: \(novoGrupo.description)")
        print("Repetir semanalmente: \(novoGrupo.repeatWeekly)")
        print("Dias agendados: \(novoGrupo.scheduledDays.map { $0.rawValue })")
    }
    
    var body: some View {
        
        NavigationStack {
            ZStack (alignment: .top) {
                Color.black.edgesIgnoringSafeArea(.all)
                
                VStack(alignment: .leading) {
                    
                    HStack {
                        
                        Button(action: {
                            showCreateGroup = false
                            showGroupView = true
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.white)
                                .font(.title)
                        }
                        
                        Text("Criar novo grupo")
                            .foregroundStyle(.white)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.leading, 8)
          
                    }
                    .padding(.top, 16)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 32)
                    
                    VStack {
                        GroupName(groupNameText: $groupNameText)
                        
                        GroupDescription(groupDescriptionText: $groupDescriptionText)
                        
                        GroupDays(scheduledDays: $scheduledDays)
                        
                        GroupEveryWeek(repeatEveryWeek: $repeatWeekly)
                    }
                    
                    Spacer()
                    
                    CustomButton(buttonMensage: "Criar novo grupo", action: salvar)
                }
            }
        }
    }
}

#Preview {
    CreateGroupPreviewWrapper()
}

struct CreateGroupPreviewWrapper: View {
    @State var showCreateGroup = false
    @State var showGroupView = false
    
    var body: some View {
        CreateGroup(
            showCreateGroup: $showCreateGroup,
            showGroupView: $showGroupView
        )
    }
}

//
//  TaskGroups.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 16/05/25.
//

import SwiftUI

struct TaskGroup: View {
    
    @Binding var showGroupView: Bool
    @Binding var showAddTask: Bool
    @Binding var selectedGroup: GroupModel?
    
    @State private var showGroups = false
    @State private var showCreateGroup = false
    @State private var groups: [GroupModel] = GroupModelMockUp.groups
    
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack(alignment: .leading) {
                
                if groups.isEmpty {
                    Text("Você ainda não criou nenhum grupo")
                        .foregroundStyle(.white)
                        .padding(.leading, 24)
                        .padding(.top, 8)
                        .font(.caption)
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(groups, id: \.id) { group in
                            HStack {
                                ZStack {
                                    Rectangle()
                                        .stroke(Color.white, lineWidth: 1)
                                        .frame(width: 10, height: 10)
                                    
                                    if selectedGroup?.id == group.id {
                                        Rectangle()
                                            .fill(Color.customGreen)
                                            .frame(width: 10, height: 10)
                                    }
                                }
                                
                                Text(group.name)
                                    .foregroundStyle(.white)
                                    .font(.caption)
                                
                                Spacer()
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedGroup = group
                            }
                            .padding(.leading, 24)
                        }
                    }
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    
                    Button {
                        showGroups = true
                    } label: {
                        Text("ver meus grupos")
                            .underline()
                            .foregroundStyle(.white)
                    }
                    
                    Spacer()
                }
            }
            .fullScreenCover(isPresented: $showGroups) {
                GroupView(
                    showGroupView: $showGroups,
                    showAddTask: $showAddTask,
                    showCreateGroup: $showCreateGroup
                )
            }
        }
    }
}

#Preview {
    @State var showGroupView = false
    @State var showAddTask = false
    @State var selectedGroup: GroupModel? = nil

    TaskGroup(
        showGroupView: $showGroupView,
        showAddTask: $showAddTask,
        selectedGroup: $selectedGroup
    )
}

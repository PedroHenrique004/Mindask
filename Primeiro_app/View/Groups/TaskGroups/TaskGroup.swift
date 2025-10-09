//
//  TaskGroups.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 16/05/25.
//

import SwiftUI
import SwiftData

struct TaskGroup: View {
    @Binding var showGroupView: Bool
    @Binding var showAddTask: Bool
    @Binding var selectedGroup: GroupModel?

    @Query var groups: [GroupModel]
    @State private var showGroups = false
    @State private var showCreateGroup = false

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(alignment: .leading) {
                if groups.isEmpty {
                    Text("Você ainda não criou nenhum grupo")
                        .foregroundStyle(.white)
                        .padding(.top, 8)
                        .font(.caption)
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .center, spacing: 8) {
                            ZStack {
                                Rectangle()
                                    .stroke(Color.white, lineWidth: 1)
                                    .frame(width: 10, height: 10)

                                if selectedGroup == nil {
                                    Rectangle()
                                        .fill(Color.customGreen)
                                        .frame(width: 10, height: 10)
                                }
                            }

                            Text(NSLocalizedString("no_group", comment: ""))
                                .foregroundStyle(.white)
                                .font(.caption)
                                .frame(height: 14, alignment: .center) // altura fixa ajustável
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedGroup = nil
                        }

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
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedGroup = group
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 24)
            .frame(maxWidth: .infinity, alignment: .leading)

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

    return TaskGroup(
        showGroupView: $showGroupView,
        showAddTask: $showAddTask,
        selectedGroup: $selectedGroup
    )
}

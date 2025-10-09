import SwiftUI
import SwiftData

struct GroupView: View {
    @Environment(\.modelContext) private var modelContext

    @Binding var showGroupView: Bool
    @Binding var showAddTask: Bool
    @Binding var showCreateGroup: Bool

    @Query var groups: [GroupModel]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.edgesIgnoringSafeArea(.all)

                VStack(alignment: .leading) {
                    HStack {
                        Button(action: {
                            showGroupView = false
                            DispatchQueue.main.async {
                                showAddTask = true
                            }
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.white)
                                .font(.title2)
                        }

                        Text(NSLocalizedString("my_groups_title", comment: ""))
                            .foregroundStyle(.white)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.leading, 8)


                        Spacer()

                        Button(action: {
                            showCreateGroup = true
                        }) {
                            Image(systemName: "plus")
                                .foregroundStyle(.white)
                                .frame(width: 44, height: 44)
                                .font(.title2)
                        }
                    }
                    .padding(.top, 16)
                    .padding(.horizontal, 16)

                    GroupsListView(groups: groups) { group in
                        deleteGroup(group)
                    }
                    .padding(.top, 16)
                }
            }
            .sheet(isPresented: $showCreateGroup) {
                CreateGroup(
                    showCreateGroup: $showCreateGroup,
                    showGroupView: $showGroupView
                )
                .presentationDragIndicator(.visible)
            }
        }
    }

    private func deleteGroup(_ group: GroupModel) {
        
        for task in group.tasks {
            if let id = task.notificationID {
                cancelTaskNotification(id: id)
            }
        }

        modelContext.delete(group)
        do {
            try modelContext.save()
        } catch {
            print("Erro ao deletar grupo: \(error.localizedDescription)")
        }
    }
}

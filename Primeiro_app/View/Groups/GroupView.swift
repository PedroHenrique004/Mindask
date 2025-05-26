import SwiftUI
import SwiftData

struct GroupView: View {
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

                        Text("Meus Grupos")
                            .foregroundStyle(.white)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.leading, 8)

                        Spacer()

                        Image(systemName: "plus")
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .font(.title2)
                            .onTapGesture {
                                showCreateGroup = true
                            }
                    }
                    .padding(.top, 16)
                    .padding(.horizontal, 16)

                    GroupsListView(groups: groups)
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
}

#Preview {
    @State var showGroupView = false
    @State var showAddTask = false
    @State var showCreateGroup = false

    GroupView(
        showGroupView: $showGroupView,
        showAddTask: $showAddTask,
        showCreateGroup: $showCreateGroup
    )
}



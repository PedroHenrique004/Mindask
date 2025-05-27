import SwiftUI

struct GroupsListView: View {
    var groups: [GroupModel]
    var onDelete: (GroupModel) -> Void  // <== recebe função de exclusão

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(groups, id: \.id) { group in
                    GroupCardView(group: group) {
                        onDelete(group)  // <== chama ao confirmar exclusão
                    }
                }
            }
            .padding()
            .background(Color.black.edgesIgnoringSafeArea(.all))
        }
    }
}

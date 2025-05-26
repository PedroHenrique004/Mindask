import SwiftUI

struct GroupsListView: View {
    
    var groups: [GroupModel]   
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(groups, id: \.id) { group in
                    GroupCardView(group: group)
                }
            }
            .padding()
            .background(Color.black.edgesIgnoringSafeArea(.all))
        }
    }
}

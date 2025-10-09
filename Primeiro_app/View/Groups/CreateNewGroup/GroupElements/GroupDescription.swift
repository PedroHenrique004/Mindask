import SwiftUI

struct GroupDescription: View {

    @Binding var groupDescriptionText: String

    var body: some View {
        VStack(alignment: .leading) {
            Text(NSLocalizedString("Descrição: ", comment: "Label do campo descrição"))
                .foregroundColor(.white)
                .font(.title2)
                .padding(.leading, 24)

            ZStack(alignment: .leading) {
                TextField("", text: $groupDescriptionText)
                    .foregroundColor(.white)
                    .font(.body)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white, lineWidth: 2)
                    )
                
                if groupDescriptionText.isEmpty {
                    Text(NSLocalizedString("group_description_placeholder", comment: "Placeholder da descrição do grupo"))
                        .foregroundColor(.customLightGray)
                        .font(.body)
                        .padding(.leading, 16)
                        .offset(y: 2)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
            
//            ZStack(alignment: .leading) {
//                TextField("", text: $groupDescriptionText)
//                    .foregroundColor(.white)
//                    .font(.body)
//                    .padding()
//                    .background(
//                        RoundedRectangle(cornerRadius: 8)
//                            .stroke(Color.white, lineWidth: 2)
//                    )
//                    .padding(.horizontal, 16)
//                    .padding(.bottom, 16)
//                
//                if groupDescriptionText.isEmpty {
//                    Text(NSLocalizedString("group_description_placeholder", comment: "Placeholder do campo nome do grupo"))
//                        .foregroundColor(.customLightGray)
//                        .padding(.leading, 32)
//                        .padding(.top, -16)
//                }
//            }
//            .padding(.horizontal, 16)
//            .padding(.bottom, 16)
        }
    }
}

#Preview {
    GroupDescriptionPreviewWrapper()
}

struct GroupDescriptionPreviewWrapper: View {
    @State var groupDescriptionText = ""

    var body: some View {
        GroupDescription(groupDescriptionText: $groupDescriptionText)
    }
}

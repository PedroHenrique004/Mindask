import SwiftUI
import SwiftData

struct CreateGroup: View {
    @Environment(\.modelContext) private var modelContext

    @State private var groupNameText: String = ""
    @State private var groupDescriptionText: String = ""
    @State private var scheduledDays: [WeekDay] = []

    @State private var showValidationAlert = false

    @Binding var showCreateGroup: Bool
    @Binding var showGroupView: Bool

    func salvar() {
        guard isValidGroup() else {
            showValidationAlert = true
            return
        }

        let novoGrupo = GroupModel(
            name: groupNameText,
            details: groupDescriptionText,
            repeatWeekly: true,
            scheduledDays: scheduledDays
        )

        modelContext.insert(novoGrupo)

        do {
            try modelContext.save()
            print("Grupo salvo com sucesso!")
        } catch {
            print("Erro ao salvar grupo: \(error.localizedDescription)")
        }

        showCreateGroup = false
        showGroupView = true
    }

    private func isValidGroup() -> Bool {
        return !groupNameText.trimmingCharacters(in: .whitespaces).isEmpty &&
               !groupDescriptionText.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color.black.edgesIgnoringSafeArea(.all)

                VStack(alignment: .leading) {
                    HStack(alignment: .center) {
                        Button(action: {
                            showCreateGroup = false
                            showGroupView = true
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.white)
                                .font(.title)
                        }

                        Text(NSLocalizedString("Criar novo grupo", comment: "Título da tela de criar grupo"))
                                                   .foregroundStyle(.white)
                                                   .font(.title)
                                                   .fontWeight(.bold)
                                                   .padding(.leading, 8)
                    }
                    .frame(minHeight: 40)
                    .padding(.top, 16)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 32)

                    VStack {
                        GroupName(groupNameText: $groupNameText)
                        GroupDescription(groupDescriptionText: $groupDescriptionText)
                        GroupDays(scheduledDays: $scheduledDays)
                    }

                    Spacer()

                    CustomButton(buttonMensage: "Criar novo grupo", action: salvar, color: Color.customGreen)
                        .alert("Por favor, preencha todos os campos antes de criar o grupo.", isPresented: $showValidationAlert) {
                            Button("OK", role: .cancel) { }
                        }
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

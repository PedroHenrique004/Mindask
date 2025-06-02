import SwiftUI
import SwiftData

struct EditGroup: View {
    @Environment(\.modelContext) private var modelContext

    var group: GroupModel

    @Binding var showEditGroup: Bool
    @Binding var showGroupView: Bool

    @State private var name: String
    @State private var description: String
    @State private var scheduledDays: [WeekDay]

    @State private var showValidationAlert = false

    init(group: GroupModel, showEditGroup: Binding<Bool>, showGroupView: Binding<Bool>) {
        self.group = group
        self._showEditGroup = showEditGroup
        self._showGroupView = showGroupView

        _name = State(initialValue: group.name)
        _description = State(initialValue: group.details)
        _scheduledDays = State(initialValue: group.scheduledDays)
    }

    func salvarAlteracoes() {
        guard isValidGroup() else {
            showValidationAlert = true
            return
        }

        group.name = name.trimmingCharacters(in: .whitespaces)
        group.details = description.trimmingCharacters(in: .whitespaces)
        group.scheduledDays = scheduledDays

        do {
            try modelContext.save()
            print("Grupo atualizado com sucesso!")
        } catch {
            print("Erro ao salvar alterações: \(error.localizedDescription)")
        }

        showEditGroup = false
        showGroupView = true
    }

    private func isValidGroup() -> Bool {
        return !name.trimmingCharacters(in: .whitespaces).isEmpty &&
               !description.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color.black.edgesIgnoringSafeArea(.all)

                VStack(alignment: .leading) {
                    HStack {
                        Button(action: {
                            showEditGroup = false
                            showGroupView = true
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.white)
                                .font(.title)
                        }

                        Text("Editar grupo")
                            .foregroundStyle(.white)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.leading, 8)
                    }
                    .padding(.top, 16)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 32)

                    VStack {
                        GroupName(groupNameText: $name)
                        GroupDescription(groupDescriptionText: $description)
                        GroupDays(scheduledDays: $scheduledDays)
                    }

                    Spacer()

                    CustomButton(buttonMensage: "Salvar alterações", action: salvarAlteracoes, color: Color.customGreen)
                        .alert("Por favor, preencha todos os campos antes de salvar.", isPresented: $showValidationAlert) {
                            Button("OK", role: .cancel) { }
                        }
                }
            }
        }
    }
}

#Preview {
    struct EditGroupPreviewWrapper: View {
        @State private var showEditGroup = true
        @State private var showGroupView = false
        @State private var group = GroupModel(name: "Grupo Exemplo", details: "Descrição", repeatWeekly: true, scheduledDays: [.monday, .wednesday])

        var body: some View {
            EditGroup(
                group: group,
                showEditGroup: $showEditGroup,
                showGroupView: $showGroupView
            )
        }
    }

    return EditGroupPreviewWrapper()
}

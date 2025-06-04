import SwiftUI

struct CustomPicker: View {

    @Binding var activePage: String
    var pages: [String]
    var referenceDate: Date
    @Binding var showSwiftAlert: Bool

    @State private var internalPage: String

    init(
        activePage: Binding<String>,
        pages: [String],
        referenceDate: Date,
        showSwiftAlert: Binding<Bool>
    ) {
        self._activePage = activePage
        self.pages = pages
        self.referenceDate = referenceDate
        self._showSwiftAlert = showSwiftAlert
        self._internalPage = State(initialValue: activePage.wrappedValue)
    }

    var body: some View {
        ZStack(alignment: .top) {
            Color.black

            Picker(selection: $internalPage, label: Text("Tarefas")) {
                ForEach(pages, id: \.self) { page in
                    Text(page).tag(page)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(16)
            .padding(.bottom, 32)
            .onChange(of: internalPage) { newValue in
                if referenceDate > Date() && newValue == "Reflita sobre o seu dia" {
                    showSwiftAlert = true
                    internalPage = "Tarefas"
                } else {
                    activePage = newValue
                }
            }
        }
        .frame(height: 44)
    }
}

import SwiftUI

struct CreateLink: View {
    @Binding var showCreateReflection: Bool
    var referenceDate: Date

    @State private var showAlert = false

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(spacing: 20) {
                Text("Ainda não refletiu sobre este dia.")
                    .foregroundColor(.white)
                    .font(.headline)

                Spacer()

                Button(action: {
                    if Calendar.current.isDateInToday(referenceDate) {
                        showCreateReflection = true
                    } else {
                        showAlert = true
                    }
                }) {
                    Text("Refletir sobre o dia")
                        .font(.headline)
                        .padding()
                        .background(Color.customGreen)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.bottom, 24)
                .alert("Só é possível refletir sobre o dia atual.", isPresented: $showAlert) {
                    Button("OK", role: .cancel) { }
                }
            }
        }
    }
}

#Preview {
    @State var showCreateReflection = false
    return CreateLink(showCreateReflection: $showCreateReflection, referenceDate: Date())
}

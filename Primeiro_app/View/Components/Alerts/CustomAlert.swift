import SwiftUI

struct CustomAlert: View {
    @Binding var isPresented: Bool

    let iconName: String
    let message: String
    let closeButtonText: String
    let onClose: () -> Void

    var body: some View {
        if isPresented {
            ZStack {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    Image(systemName: iconName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.white)

                    Text(message)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .foregroundColor(.white)
                        .font(.caption)

                    Button(action: {
                        withAnimation {
                            isPresented = false
                        }
                        onClose()  // ✅ Executa ação ao fechar
                    }) {
                        Text(closeButtonText)
                            .padding()
                            .foregroundColor(.white)
                            .cornerRadius(10)
                            .underline(true)
                            .font(.headline)
                    }
                }
                .padding()
                .background(Color.customGray)
                .cornerRadius(20)
                .padding(.horizontal, 40)
                .shadow(radius: 10)
            }
            .transition(.opacity)
            .animation(.easeInOut, value: isPresented)
        }
    }
}

struct CustomAlert_Previews: PreviewProvider {
    @State static var showAlert = true

    static var previews: some View {
        CustomAlert(
            isPresented: $showAlert,
            iconName: "exclamationmark.triangle.fill",
            message: "Grupos são uma forma de organizar suas tarefas que possuem padrões e se repetem com frequência na sua rotina.",
            closeButtonText: "Fechar",
            onClose: {
                print("Fechou o alerta!")
            }
        )
    }
}

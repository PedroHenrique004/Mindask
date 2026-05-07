import SwiftUI
import SwiftData

struct Reflection: View {

    let referenceDate: Date
    let reflection: ReflectionModel
    @Binding var updateTrigger: UUID
    @State private var isEditing: Bool = false

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black
                .edgesIgnoringSafeArea(.all)

            VStack(alignment: .leading) {
                if referenceDate > Date() {
                    Text("Não é possível refletir sobre um dia que ainda não passou.")
                        .foregroundColor(.white)
                        .font(.headline)
                        .padding()
                } else {
                    ScrollView(.vertical, showsIndicators: true) {
                        
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Nota:")
                                .foregroundColor(.white)
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding(.horizontal)
                                .padding(.bottom, 16)

                            HStack(spacing: 0) {
                                ForEach(0..<5, id: \.self) { index in
                                    Image(systemName: index < reflection.grade ? "star.fill" : "star")
                                        .resizable()
                                        .foregroundStyle(.white)
                                        .scaledToFit()
                                        .frame(maxWidth: .infinity, maxHeight: 24)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 32)


                            Text("Frase do dia:")
                                .foregroundColor(.white)
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding(.horizontal)
                                .padding(.bottom, 16)

                            Text("\"\(reflection.dailyPhrase)\"")
                                .foregroundColor(.white)
                                .font(.body)
                                .padding(.horizontal)
                                .padding(.bottom, 16)

                            Text("Reflexão:")
                                .foregroundColor(.white)
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding(.horizontal)
                                .padding(.bottom, 16)

                            Text(reflection.reflection)
                                .foregroundColor(.white)
                                .font(.body)
                                .padding(.horizontal)
                        }
                        .padding(.top, 16)
                    }
                    
                    if Calendar.current.isDateInToday(referenceDate) {
                        CustomButton(
                            buttonMensage: "Editar",
                            action: {
                                isEditing = true
                            },
                            color: Color.customGreen
                        )
                        .padding()
                    }
                }
            }
        }
        .sheet(isPresented: $isEditing) {
            CreateReflection(
                referenceDate: referenceDate,
                updateTrigger: $updateTrigger,
                existingReflection: reflection
            )
        }
    }
}

#Preview {
    Reflection(
        referenceDate: Date(),
        reflection: ReflectionModel(
            dailyPhrase: "Exemplo",
            grade: 5,
            reflection: "Reflexão de exemplo"
        ),
        updateTrigger: .constant(UUID())
    )
}

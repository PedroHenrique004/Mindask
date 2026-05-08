import SwiftUI
import SwiftData
import FoundationModels

struct Reflection: View {

    let referenceDate: Date
    let reflection: ReflectionModel
    @Binding var updateTrigger: UUID
    @State private var isEditing: Bool = false
    @State private var isGeneratingInsight: Bool = false
    @State private var insightError: String? = nil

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
                                
                            if let insight = reflection.aiInsight {
                                HStack {
                                    Text("💡 Insight da IA:")
                                        .foregroundColor(.customGreen)
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        
                                    Spacer()
                                    
                                    Button(action: generateInsight) {
                                        if isGeneratingInsight {
                                            ProgressView()
                                                .tint(.customGreen)
                                        } else {
                                            Image(systemName: "arrow.triangle.2.circlepath")
                                                .foregroundColor(.customGreen)
                                                .font(.title3)
                                        }
                                    }
                                    .disabled(isGeneratingInsight)
                                }
                                .padding(.horizontal)
                                .padding(.top, 16)
                                .padding(.bottom, 8)
                                
                                Text(insight)
                                    .foregroundColor(.white)
                                    .font(.body)
                                    .italic()
                                    .padding(.horizontal)
                            } else {
                                Button(action: generateInsight) {
                                    if isGeneratingInsight {
                                        ProgressView()
                                            .tint(.customGreen)
                                            .padding(.horizontal)
                                    } else {
                                        HStack {
                                            Image(systemName: "sparkles")
                                            Text("Gerar Insight com IA")
                                        }
                                        .foregroundColor(.customGreen)
                                        .fontWeight(.semibold)
                                        .padding(.horizontal)
                                    }
                                }
                                .disabled(isGeneratingInsight)
                                .padding(.top, 16)
                            }

                            if let error = insightError {
                                Text(error)
                                    .foregroundColor(.red)
                                    .font(.caption)
                                    .padding(.horizontal)
                            }
                        }
                        .padding(.top, 16)
                        .padding(.bottom, 32)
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
    
    private func generateInsight() {
        isGeneratingInsight = true
        insightError = nil
        
        Task {
            do {
                let model = SystemLanguageModel.default
                
                guard case .available = model.availability else {
                    await MainActor.run {
                        insightError = "IA indisponível neste dispositivo."
                        isGeneratingInsight = false
                    }
                    return
                }
                
                let prompt = "O usuário teve um dia nota \(reflection.grade) de 5. Frase do dia: '\(reflection.dailyPhrase)'. Reflexão: '\(reflection.reflection)'. Dê um insight empático e breve."
                
                let session = LanguageModelSession(
                    instructions: Instructions("Você é um mentor empático de bem-estar.")
                )
                
                let response = try await session.respond(to: prompt)
                
                await MainActor.run {
                    reflection.aiInsight = response.content
                    isGeneratingInsight = false
                }
            } catch {
                await MainActor.run {
                    let errorStr = error.localizedDescription
                    if errorStr.contains("GenerationError erro -1") || errorStr.contains("assets") {
                        insightError = "Os modelos da IA da Apple ainda não foram baixados neste dispositivo/simulador."
                    } else {
                        insightError = "Erro: \(errorStr)"
                    }
                    isGeneratingInsight = false
                }
            }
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

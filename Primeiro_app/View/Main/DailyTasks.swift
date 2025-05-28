import SwiftUI
import UIKit
import SwiftData

struct DailyTasks: View {

    @State var activePage: String = "Tarefas"
    var pages: [String] = ["Tarefas", "Reflita sobre o seu dia"]
    @State var activePageIndex: Int = 0

    @Binding var selectedTabIndex: Int
    @State var isPresented: Bool = false
    @State var showAddTask = false
    @State var showCreateReflection = false
    @State var updateTrigger = UUID()

    var referenceDate: Date

    @Environment(\.modelContext) private var modelContext
    @State private var reflections: [ReflectionModel] = []

    var utils = TimeUtils()

    init(selectedTabIndex: Binding<Int>, referenceDate: Date = Date()) {
        self._selectedTabIndex = selectedTabIndex
        self.referenceDate = referenceDate

        UISegmentedControl.appearance().backgroundColor = .customGray
        UISegmentedControl.appearance().selectedSegmentTintColor = .customGreen
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
    }

    private var reflectionForDate: ReflectionModel? {
        reflections.first
    }

    private func loadReflections() {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: referenceDate)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!

        let descriptor = FetchDescriptor<ReflectionModel>(
            predicate: #Predicate {
                $0.createdTo >= startOfDay && $0.createdTo < endOfDay
            }
        )
        do {
            reflections = try modelContext.fetch(descriptor)
        } catch {
            print("❌ Erro ao buscar reflexões: \(error)")
        }
    }

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            NavigationStack {
                VStack(spacing: 0) {
                    ZStack(alignment: .topLeading) {
                        VStack(alignment: .leading) {
                            TodayDate(referenceDate: referenceDate)
                            CustomPicker(activePage: $activePage, pages: pages)

                            Group {
                                if activePage == "Tarefas" {
                                    TasksView(referenceDate: referenceDate)
                                } else {
                                    if referenceDate > Date() {
                                        CustomAlert(
                                            isPresented: $isPresented,
                                            iconName: "questionmark",
                                            message: "Você não pode refletir sobre um dia que ainda não passou!",
                                            closeButtonText: "Voltar",
                                            onClose: {
                                                activePage = "Tarefas"
                                            }
                                        )
                                    } else {
                                        if let reflection = reflectionForDate {
                                            Reflection(
                                                referenceDate: referenceDate,
                                                reflection: reflection,
                                                updateTrigger: $updateTrigger
                                            )
                                            .id(updateTrigger)
                                        } else {
                                            CreateLink(showCreateReflection: $showCreateReflection)
                                                .id(updateTrigger)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .sheet(isPresented: $showCreateReflection) {
                        CreateReflection(
                            referenceDate: referenceDate,
                            updateTrigger: $updateTrigger
                        )
                        .environment(\.modelContext, modelContext)
                    }
                    .sheet(isPresented: $showAddTask) {
                        if referenceDate >= Calendar.current.startOfDay(for: Date()) {
                            NavigationStack {
                                NewTask(showAddTask: $showAddTask, isPresented: isPresented)
                                    .presentationDragIndicator(.visible)
                                    .environment(\.modelContext, modelContext)
                            }
                        } else {
                            EmptyView()
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .navigation) {
                        Text(toolbarMessage)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                    }

                    if toolbarMessage == "Tarefas" && referenceDate >= Calendar.current.startOfDay(for: Date()) {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button(action: {
                                showAddTask = true
                            }) {
                                Image(systemName: "plus")
                                    .foregroundStyle(.white)
                                    .fontWeight(.bold)
                            }
                        }
                    }
                }
            }
        }
        .id(updateTrigger)
        .onAppear {
            loadReflections()
            utils.generateWeeklyTasksIfNeeded(modelContext: modelContext)
        }
        .onChange(of: updateTrigger) { _ in
            loadReflections()
        }
    }

    var toolbarMessage: String {
        switch selectedTabIndex {
        case 1: return "Tarefas"
        case 2: return "Planeje sua semana"
        case 3: return "Organize sua agenda"
        case 4: return "Destrave seu potencial"
        default: return "Bem-vindo"
        }
    }
}

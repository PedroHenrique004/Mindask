import SwiftUI
import UIKit
import SwiftData

struct DailyTasks: View {

    @State var activePage: String = NSLocalizedString("tasks_label", comment: "")
    var pages: [String] = [
        NSLocalizedString("tasks_label", comment: ""),
        NSLocalizedString("reflect_on_day", comment: "")
    ]
    @State var activePageIndex: Int = 0

    @Binding var selectedTabIndex: Int
    @State var isPresented: Bool = false
    @State var showAddTask = false
    @State var showCreateReflection = false
    @State var updateTrigger = UUID()
    @State private var showFutureAlert = false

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
            print("Erro ao buscar reflexões: \(error)")
        }
    }

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            VStack(spacing: 0) {
                VStack(spacing: 12) {

                    if !Calendar.current.isDate(referenceDate, inSameDayAs: Date()) {
                        Capsule()
                            .fill(Color.white.opacity(0.3))
                            .frame(width: 40, height: 5)
                            .padding(.top, 8)
                    }

                    HStack {
                        Text(NSLocalizedString("tasks_label", comment: ""))
                            .foregroundColor(.white)
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Spacer()

                        if referenceDate >= Calendar.current.startOfDay(for: Date()) {
                            Button(action: {
                                showAddTask = true
                            }) {
                                Image(systemName: "plus")
                                    .foregroundColor(.white)
                                    .font(.title2)
                                    .padding(8)
                                    .background(Color.white.opacity(0.2))
                                    .clipShape(Circle())
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .background(Color.black)

                VStack(alignment: .leading) {
                    TodayDate(referenceDate: referenceDate)
                    CustomPicker(
                        activePage: $activePage,
                        pages: pages,
                        referenceDate: referenceDate,
                        showSwiftAlert: $showFutureAlert
                    )

                    Group {
                        if activePage == NSLocalizedString("tasks_label", comment: "") {
                            TasksView(referenceDate: referenceDate)
                        } else {
                            if referenceDate > Date() {
                                EmptyView()
                            } else {
                                if let reflection = reflectionForDate {
                                    Reflection(
                                        referenceDate: referenceDate,
                                        reflection: reflection,
                                        updateTrigger: $updateTrigger
                                    )
                                    .id(updateTrigger)
                                } else {
                                    CreateLink(
                                        showCreateReflection: $showCreateReflection,
                                        referenceDate: referenceDate,
                                        reflection: .init(
                                            dailyPhrase: "",
                                            createdTo: referenceDate,
                                            grade: 3,
                                            reflection: "",
                                            notificationHour: Date()
                                        )
                                    )
                                    .id(updateTrigger)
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
                            NewTask(showAddTask: $showAddTask, isPresented: isPresented, referenceDate: referenceDate)
                                .presentationDragIndicator(.visible)
                                .environment(\.modelContext, modelContext)
                        }
                    } else {
                        EmptyView()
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
        .alert(NSLocalizedString("cannot_reflect_future", comment: ""), isPresented: $showFutureAlert) {
            Button("OK", role: .cancel) { }
        }
    }

    var toolbarMessage: String {
        switch selectedTabIndex {
        case 1: return NSLocalizedString("tasks_label", comment: "")
        case 2: return NSLocalizedString("plan_your_week", comment: "")
        case 3: return NSLocalizedString("organize_schedule", comment: "")
        case 4: return NSLocalizedString("unlock_potential", comment: "")
        default: return NSLocalizedString("welcome", comment: "")
        }
    }
}






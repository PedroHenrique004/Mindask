import SwiftUI
import SwiftData

struct WeekList: View {

    @Environment(\.modelContext) private var modelContext
    @Query private var reflections: [ReflectionModel]

    var utils = TimeUtils()

    @State private var selectedDate: Date = Date()
    @State private var showDailyTasks: Bool = false
    @State private var reloadTrigger = UUID()

    var weekDates: [Date] {
        let calendar = Calendar.current
        let today = Date()
        let weekday = calendar.component(.weekday, from: today)
        let startOfWeek = calendar.date(byAdding: .day, value: -(weekday - 1), to: today) ?? today
        return (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: startOfWeek) }
    }

    func localizedWeekday(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateFormat = "EEEE"
        return formatter.string(from: date).capitalized
    }

    func reflection(for date: Date) -> ReflectionModel? {
        let formattedDate = utils.formatDateDay(date: date)
        return reflections.first(where: { utils.formatDateDay(date: $0.createdTo) == formattedDate })
    }

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea(.all)

            List {
                ForEach(Array(0..<7), id: \.self) { index in
                    let date = weekDates[index]
                    let dayName = localizedWeekday(for: date)

                    Group {
                        if date <= Date() {
                            WeekCard(
                                dayName: dayName,
                                date: utils.formatDateDay(date: date),
                                reflection: reflection(for: date)
                            )
                        } else {
                            FutureDay(
                                dayName: dayName,
                                date: utils.formatDateDay(date: date)
                            )
                        }
                    }
                    .onTapGesture {
                        selectedDate = date
                        showDailyTasks = true
                        reloadTrigger = UUID()
                    }
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                }
            }
            .id(reloadTrigger)
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .padding(.top, 16)
        }
        .sheet(isPresented: $showDailyTasks) {
            DailyTasks(
                selectedTabIndex: .constant(0),
                referenceDate: selectedDate
            )
        }
    }
}

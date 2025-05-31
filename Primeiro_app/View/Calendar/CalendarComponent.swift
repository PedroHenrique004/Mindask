//
//  CalendarComponent.swift
//  MindAsk
//
//  Created by Pedro Santos on 30/05/25.
//

import SwiftUI

struct CalendarComponent: View {

    var weekDay: [WeekDay] = WeekDay.allCases
    var reflections: [ReflectionModel] = []

    @State private var currentDate: Date = Date()

    var monthName: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.dateFormat = "LLLL"
        return formatter.string(from: currentDate).capitalized
    }

    var currentYear: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.dateFormat = "yyyy"
        return formatter.string(from: currentDate)
    }

    var daysInMonth: [Int] {
        let calendar = Calendar.current
        guard let range = calendar.range(of: .day, in: .month, for: currentDate) else { return [] }
        return Array(range)
    }

    var firstWeekdayIndex: Int {
        let calendar = Calendar(identifier: .gregorian)
        var components = calendar.dateComponents([.year, .month], from: currentDate)
        components.day = 1
        let firstDayOfMonth = calendar.date(from: components)!
        let weekday = calendar.component(.weekday, from: firstDayOfMonth)
        return weekday
    }

    var body: some View {
        VStack {
            // Cabeçalho
            HStack {
                Button {
                    changeMonth(by: -1)
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.white)
                        .font(.title2)
                }

                Text("\(monthName) de \(currentYear)")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .padding(.horizontal, 24)

                Button {
                    changeMonth(by: 1)
                } label: {
                    Image(systemName: "chevron.right")
                        .foregroundStyle(.white)
                        .font(.title2)
                }
            }
            .padding(.bottom, 48)

            // Dias da semana
            HStack {
                ForEach(weekDay, id: \.self) { day in
                    Text(day.shortSymbol)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                }
            }

            // Grade
            let totalGridItems = daysInMonth.count + (firstWeekdayIndex - 1)
            let columns = Array(repeating: GridItem(.flexible()), count: 7)

            LazyVGrid(columns: columns) {
                ForEach(0..<totalGridItems, id: \.self) { index in
                    if index < firstWeekdayIndex - 1 {
                        Color.clear
                            .aspectRatio(1, contentMode: .fit)
                    } else {
                        let day = index - (firstWeekdayIndex - 2)
                        let reflection = reflectionFor(day: day)

                        let isToday = isToday(day: day)

                        Text("\(day)")
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(
                                Rectangle()
                                    .fill(isToday ? Color.customGray : colorBasedOnGrade(reflection))
                                    .cornerRadius(8)
                            )
                            .shadow(
                                color: isToday ? colorBasedOnGrade(reflection).opacity(0.6) : Color.clear,
                                radius: isToday ? 10 : 0,
                                x: 0,
                                y: 4
                            )
                            .padding(.bottom, 16)
                    }
                }
            }
            .padding(.top, 32)
        }
        .padding()
    }

    // MARK: - Funções auxiliares

    private func changeMonth(by value: Int) {
        if let newDate = Calendar.current.date(byAdding: .month, value: value, to: currentDate) {
            currentDate = newDate
        }
    }

    private func reflectionFor(day: Int) -> ReflectionModel? {
        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month], from: currentDate)
        components.day = day
        guard let date = calendar.date(from: components) else { return nil }

        return reflections.first {
            calendar.isDate($0.createdTo, inSameDayAs: date)
        }
    }

    private func isToday(day: Int) -> Bool {
        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month], from: currentDate)
        components.day = day
        guard let date = calendar.date(from: components) else { return false }

        return calendar.isDateInToday(date)
    }

    private func colorBasedOnGrade(_ reflection: ReflectionModel?) -> Color {
        if let grade = reflection?.grade {
            return grade >= 3 ? Color.customGreen : Color.customRed
        } else {
            return Color.customGray
        }
    }
}

#Preview {
    let exampleReflections = [
        ReflectionModel(
            dailyPhrase: "Foi um dia bom",
            createdTo: Calendar.current.date(from: DateComponents(year: 2025, month: 5, day: 30))!,
            grade: 8,
            reflection: "Completei as tarefas."
        ),
        ReflectionModel(
            dailyPhrase: "Dia difícil",
            createdTo: Calendar.current.date(from: DateComponents(year: 2025, month: 5, day: 15))!,
            grade: 2,
            reflection: "Muita coisa não deu certo."
        )
    ]

    return CalendarComponent(weekDay: WeekDay.allCases, reflections: exampleReflections)
}

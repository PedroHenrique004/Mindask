import SwiftUI

struct WeekCard: View {

    var dayName: String
    var date: String
    var reflection: ReflectionModel?

    var utils = TimeUtils()

    var isToday: Bool {
        utils.formatDateDay(date: Date()) == date
    }

    var body: some View {
        VStack {
            CardName(dayName: dayName, date: date)

            Rectangle()
                .frame(height: 1)
                .foregroundColor(.white.opacity(0.3))

            HStack {
                VStack(alignment: .leading) {
                    QuoteWeek(quote: reflection?.dailyPhrase)
                    StarsWeek(stars: reflection?.grade)
                }
                Spacer()
                Image(systemName: "hand.point.up.left")
                    .foregroundStyle(.white)
            }
            .padding(.vertical, 24)
        }
        .padding(.horizontal, 24)
        .background(
            Rectangle()
                .fill(isToday ? Color.customGray : colorBasedOnGrade)
                .cornerRadius(15)
                .shadow(
                    color: isToday ? colorBasedOnGrade.opacity(0.6) : Color.clear,
                    radius: isToday ? 10 : 0,
                    x: 0,
                    y: 4
                )
        )
    }

    var colorBasedOnGrade: Color {
        if let grade = reflection?.grade {
            return grade >= 3 ? Color.customGreen : Color.customRed
        } else {
            return Color.customGray
        }
    }
}

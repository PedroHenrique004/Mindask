import Foundation

public enum WeekDay: String, CaseIterable, Codable, Identifiable {
    case sunday = "D"
    case monday = "S"
    case tuesday = "T"
    case wednesday = "Q"
    case thursday = "Q2"
    case friday = "S2"
    case saturday = "S3"

    public var id: String { self.rawValue }

    public var shortSymbol: String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateFormat = "EEEE"

        let calendar = Calendar(identifier: .gregorian)
        let today = Date()

        var components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today)

        let targetWeekday: Int
        switch self {
        case .sunday: targetWeekday = 1
        case .monday: targetWeekday = 2
        case .tuesday: targetWeekday = 3
        case .wednesday: targetWeekday = 4
        case .thursday: targetWeekday = 5
        case .friday: targetWeekday = 6
        case .saturday: targetWeekday = 7
        }

        components.weekday = targetWeekday

        let weekdayDate = calendar.date(from: components) ?? today
        let fullName = formatter.string(from: weekdayDate).capitalized

        // Retorna apenas a primeira letra
        return String(fullName.prefix(1))
    }
}

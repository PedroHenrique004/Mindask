import Foundation

public class GroupModel: ObservableObject, Identifiable, Hashable {
    @Published public var id: UUID
    @Published public var name: String
    @Published public var description: String
    @Published public var repeatWeekly: Bool
    @Published public var scheduledDays: [WeekDay]
    @Published public var tasks: [TaskModel]

    public init(
        name: String,
        description: String,
        repeatWeekly: Bool,
        scheduledDays: [WeekDay],
        tasks: [TaskModel] = [],
        id: UUID = UUID()
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.repeatWeekly = repeatWeekly
        self.scheduledDays = scheduledDays
        self.tasks = tasks
    }

    public static func == (lhs: GroupModel, rhs: GroupModel) -> Bool {
        return lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeWage: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var employeeId: String?
        public var title: String?
        public var hourlyRate: Square.Money?

        public init(id: String? = nil, employeeId: String? = nil, title: String? = nil, hourlyRate: Square.Money? = nil) {
            self.id = id
            self.employeeId = employeeId
            self.title = title
            self.hourlyRate = hourlyRate
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBreakTypeResponse: Hashable, Sendable, JSON.Coded {
        public var breakType: Square.BreakType?
        public var errors: [Square.Error]?

        public init(breakType: Square.BreakType? = nil, errors: [Square.Error]? = nil) {
            self.breakType = breakType
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmployeeWagesResponse: Hashable, Sendable, JSON.Coded {
        public var employeeWages: [Square.EmployeeWage]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(employeeWages: [Square.EmployeeWage]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.employeeWages = employeeWages
            self.cursor = cursor
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmployeeWageResponse: Hashable, Sendable, JSON.Coded {
        public var employeeWage: Square.EmployeeWage?
        public var errors: [Square.Error]?

        public init(employeeWage: Square.EmployeeWage? = nil, errors: [Square.Error]? = nil) {
            self.employeeWage = employeeWage
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPublishScheduledShiftsResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [String: Square.PublishScheduledShiftResponse]?
        public var errors: [Square.Error]?

        public init(responses: [String: Square.PublishScheduledShiftResponse]? = nil, errors: [Square.Error]? = nil) {
            self.responses = responses
            self.errors = errors
        }
    }
}

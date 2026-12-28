public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmployeesResponse: Hashable, Sendable, JSON.Coded {
        public var employees: [Square.Employee]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(employees: [Square.Employee]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.employees = employees
            self.cursor = cursor
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveEmployeeResponse: Hashable, Sendable, JSON.Coded {
        public var employee: Square.Employee?
        public var errors: [Square.Error]?

        public init(employee: Square.Employee? = nil, errors: [Square.Error]? = nil) {
            self.employee = employee
            self.errors = errors
        }
    }
}

import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct EmployeeWages: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Labor {
    public var employeeWages: Square.Path.Labor.EmployeeWages { .init(contract: contract) }
}

extension Square.Path.Labor.EmployeeWages {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(employeeId: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Square.Failure) -> Square.ListEmployeeWagesResponse {
        try await self.contract.labor.employeeWages.list(SquareContracts2.Labor.EmployeeWages.Request.ListQuery(employeeId: employeeId, limit: limit, cursor: cursor))
    }
}

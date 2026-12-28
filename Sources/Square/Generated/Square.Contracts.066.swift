public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Employees: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var employees: Square.Path.Employees { .init(contract: contract) }
}

extension Square.Path.Employees {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        locationId: String? = nil,
        status: SquareContracts1.Employees.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Square.Failure) -> Square.ListEmployeesResponse {
        try await self.contract.employees.list(SquareContracts1.Employees.Request.ListQuery(locationId: locationId, status: status, limit: limit, cursor: cursor))
    }
}

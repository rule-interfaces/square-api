import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path.Labor {
    public struct EmployeeWage: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Labor {
    public func employeeWage(_ id: String) -> Square.Path.Labor.EmployeeWage { .init(contract: contract, id: id) }
}

extension Square.Path.Labor.EmployeeWage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.GetEmployeeWageResponse { try await self.contract.labor.employeeWages.get(id: self.id) }
}

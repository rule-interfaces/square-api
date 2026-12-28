import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Employee: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path {
    public func employee(_ id: String) -> Square.Path.Employee { .init(contract: contract, id: id) }
}

extension Square.Path.Employee {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.RetrieveEmployeeResponse { try await self.contract.employees.get(id: self.id) }
}

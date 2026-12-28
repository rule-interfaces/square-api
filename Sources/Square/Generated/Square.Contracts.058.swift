import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customers {
    public struct Segments: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Customers {
    public var segments: Square.Path.Customers.Segments { .init(contract: contract) }
}

extension Square.Path.Customers.Segments {
    public func list(cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.ListCustomerSegmentsResponse {
        try await self.contract.customers.segments.list(SquareContracts1.Customers.Segments.Request.ListQuery(cursor: cursor, limit: limit))
    }
}

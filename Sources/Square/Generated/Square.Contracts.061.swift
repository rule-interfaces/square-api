import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Customers {
    public struct Segment: Sendable {
        package let contract: SquareContracts.API
        package let segmentId: String
    }
}

extension Square.Path.Customers {
    public func segment(_ segmentId: String) -> Square.Path.Customers.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Square.Path.Customers.Segment {
    public func get() async throws(Square.Failure) -> Square.RetrieveCustomerSegmentResponse { try await self.contract.customers.segments.get(segmentId: self.segmentId) }
}

import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Vendors {
    public struct BulkUpdate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Vendors {
    public var bulkUpdate: Square.Path.Vendors.BulkUpdate { .init(contract: contract) }
}

extension Square.Path.Vendors.BulkUpdate {
    public func update(vendors: [String: Square.UpdateVendorRequest]) async throws(Square.Failure) -> Square.BulkUpdateVendorsResponse {
        try await self.contract.vendors.bulkUpdate.update(SquareContracts3.Vendors.BulkUpdate.Request.Update(vendors: vendors))
    }
}

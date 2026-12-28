import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Vendors {
    public struct BulkRetrieve: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Vendors {
    public var bulkRetrieve: Square.Path.Vendors.BulkRetrieve { .init(contract: contract) }
}

extension Square.Path.Vendors.BulkRetrieve {
    public func create(vendorIds: [String]? = nil) async throws(Square.Failure) -> Square.BulkRetrieveVendorsResponse {
        try await self.contract.vendors.bulkRetrieve.create(SquareContracts3.Vendors.BulkRetrieve.Request.Create(vendorIds: vendorIds))
    }
}

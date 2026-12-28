import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Vendors {
    public struct BulkCreate: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Vendors {
    public var bulkCreate: Square.Path.Vendors.BulkCreate { .init(contract: contract) }
}

extension Square.Path.Vendors.BulkCreate {
    public func create(vendors: [String: Square.Vendor]) async throws(Square.Failure) -> Square.BulkCreateVendorsResponse {
        try await self.contract.vendors.bulkCreate.create(SquareContracts3.Vendors.BulkCreate.Request.Create(vendors: vendors))
    }
}

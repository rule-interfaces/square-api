import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Vendors {
    public struct Create: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Vendors {
    public var create: Square.Path.Vendors.Create { .init(contract: contract) }
}

extension Square.Path.Vendors.Create {
    public func callAsFunction(idempotencyKey: String, vendor: Square.Vendor? = nil) async throws(Square.Failure) -> Square.CreateVendorResponse {
        try await self.contract.vendors.create(SquareContracts3.Vendors.Create.RequestValues.CallAsFunction(idempotencyKey: idempotencyKey, vendor: vendor))
    }
}

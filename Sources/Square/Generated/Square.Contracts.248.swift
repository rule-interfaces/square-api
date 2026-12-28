import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Vendor: Sendable {
        package let contract: SquareContracts.API
        package let vendorId: String
    }
}

extension Square.Path {
    public func vendor(_ vendorId: String) -> Square.Path.Vendor { .init(contract: contract, vendorId: vendorId) }
}

extension Square.Path.Vendor {
    public func get() async throws(Square.Failure) -> Square.RetrieveVendorResponse { try await self.contract.vendors.get(vendorId: self.vendorId) }

    public func update(vendor: Square.Vendor, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.UpdateVendorResponse {
        try await self.contract.vendors.update(vendorId: self.vendorId, SquareContracts3.Vendors.Request.Update(vendor: vendor, idempotencyKey: idempotencyKey))
    }
}

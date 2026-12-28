import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Invoices: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var invoices: Square.Path.Invoices { .init(contract: contract) }
}

extension Square.Path.Invoices {
    public func list(locationId: String, cursor: String? = nil, limit: Int64? = nil) async throws(Square.Failure) -> Square.ListInvoicesResponse {
        try await self.contract.invoices.list(SquareContracts2.Invoices.Request.ListQuery(locationId: locationId, cursor: cursor, limit: limit))
    }

    public func create(invoice: Square.Invoice, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.CreateInvoiceResponse {
        try await self.contract.invoices.create(SquareContracts2.Invoices.Request.Create(invoice: invoice, idempotencyKey: idempotencyKey))
    }
}

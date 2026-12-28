import Square_Contracts_2
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Invoice: Sendable {
        package let contract: SquareContracts.API
        package let invoiceId: String
    }
}

extension Square.Path {
    public func invoice(_ invoiceId: String) -> Square.Path.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Square.Path.Invoice {
    public func get() async throws(Square.Failure) -> Square.GetInvoiceResponse { try await self.contract.invoices.get(invoiceId: self.invoiceId) }

    public func update(invoice: Square.Invoice, idempotencyKey: String? = nil, fieldsToClear: [String]? = nil) async throws(Square.Failure) -> Square.UpdateInvoiceResponse {
        try await self.contract.invoices.update(invoiceId: self.invoiceId, SquareContracts2.Invoices.Request.Update(invoice: invoice, idempotencyKey: idempotencyKey, fieldsToClear: fieldsToClear))
    }

    public func delete(version: Int64? = nil) async throws(Square.Failure) -> Square.DeleteInvoiceResponse {
        try await self.contract.invoices.delete(invoiceId: self.invoiceId, SquareContracts2.Invoices.Request.DeleteQuery(version: version))
    }

    public func cancel(version: Int64) async throws(Square.Failure) -> Square.CancelInvoiceResponse {
        try await self.contract.invoices.cancel(invoiceId: self.invoiceId, SquareContracts2.Invoices.Request.Cancel(version: version))
    }

    public func publish(version: Int64, idempotencyKey: String? = nil) async throws(Square.Failure) -> Square.PublishInvoiceResponse {
        try await self.contract.invoices.publish(invoiceId: self.invoiceId, SquareContracts2.Invoices.Request.Publish(version: version, idempotencyKey: idempotencyKey))
    }
}

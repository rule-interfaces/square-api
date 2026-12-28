import Square_Contracts_2
public import Square_Types
public import Square_Types_1

extension Square.Path.Invoice {
    public struct Attachment: Sendable {
        package let contract: SquareContracts.API
        package let invoiceId: String
        package let attachmentId: String
    }
}

extension Square.Path.Invoice {
    public func attachment(_ attachmentId: String) -> Square.Path.Invoice.Attachment { .init(contract: contract, invoiceId: invoiceId, attachmentId: attachmentId) }
}

extension Square.Path.Invoice.Attachment {
    public func delete() async throws(Square.Failure) -> Square.DeleteInvoiceAttachmentResponse {
        try await self.contract.invoices.attachments.delete(invoiceId: self.invoiceId, attachmentId: self.attachmentId)
    }
}

public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Square_Contracts_2
public import Square_Types
public import Square_Types_1

extension Square.Path.Invoice {
    public struct Attachments: Sendable {
        package let contract: SquareContracts.API
        package let invoiceId: String
    }
}

extension Square.Path.Invoice {
    public var attachments: Square.Path.Invoice.Attachments { .init(contract: contract, invoiceId: invoiceId) }
}

extension Square.Path.Invoice.Attachments {
    public func create(
        imageFile: HTTP.Body.Multipart.File? = nil,
        request: Square.Encoded<Square.CreateInvoiceAttachmentRequest>? = nil
    ) async throws(Square.Failure) -> Square.CreateInvoiceAttachmentResponse {
        try await self.contract.invoices.attachments.create(invoiceId: self.invoiceId, SquareContracts2.Invoices.Attachments.Request.Create(imageFile: imageFile, request: request))
    }
}

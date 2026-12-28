public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInvoiceAttachmentRequest: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?
        public var description: String?

        public init(idempotencyKey: String? = nil, description: String? = nil) {
            self.idempotencyKey = idempotencyKey
            self.description = description
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInvoiceAttachmentResponse: Hashable, Sendable, JSON.Coded {
        public var attachment: Square.InvoiceAttachment?
        public var errors: [Square.Error]?

        public init(attachment: Square.InvoiceAttachment? = nil, errors: [Square.Error]? = nil) {
            self.attachment = attachment
            self.errors = errors
        }
    }
}

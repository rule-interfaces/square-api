public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRecipientTaxIds: Hashable, Sendable, JSON.Coded {
        public var euVat: String?

        public init(euVat: String? = nil) {
            self.euVat = euVat
        }
    }
}

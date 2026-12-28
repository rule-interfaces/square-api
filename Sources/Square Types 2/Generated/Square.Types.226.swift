public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVendorRequest: Hashable, Sendable, JSON.Coded {
        public var vendor: Square.Vendor
        public var idempotencyKey: String?

        public init(vendor: Square.Vendor, idempotencyKey: String? = nil) {
            self.vendor = vendor
            self.idempotencyKey = idempotencyKey
        }
    }
}

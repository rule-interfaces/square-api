public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyNowPayLaterDetails: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var afterpayDetails: Square.AfterpayDetails?
        public var clearpayDetails: Square.ClearpayDetails?
        public var errors: [Square.Error]?

        public init(brand: String? = nil, afterpayDetails: Square.AfterpayDetails? = nil, clearpayDetails: Square.ClearpayDetails? = nil, errors: [Square.Error]? = nil) {
            self.brand = brand
            self.afterpayDetails = afterpayDetails
            self.clearpayDetails = clearpayDetails
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashAppDetails: Hashable, Sendable, JSON.Coded {
        public var buyerFullName: String?
        public var buyerCountryCode: String?
        public var buyerCashtag: String?

        public init(buyerFullName: String? = nil, buyerCountryCode: String? = nil, buyerCashtag: String? = nil) {
            self.buyerFullName = buyerFullName
            self.buyerCountryCode = buyerCountryCode
            self.buyerCashtag = buyerCashtag
        }
    }
}

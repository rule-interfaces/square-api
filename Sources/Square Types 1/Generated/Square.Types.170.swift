public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalWalletDetails: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var brand: String?
        public var cashAppDetails: Square.CashAppDetails?
        public var lightningDetails: Square.LightningDetails?
        public var errors: [Square.Error]?

        public init(status: String? = nil, brand: String? = nil, cashAppDetails: Square.CashAppDetails? = nil, lightningDetails: Square.LightningDetails? = nil, errors: [Square.Error]? = nil) {
            self.status = status
            self.brand = brand
            self.cashAppDetails = cashAppDetails
            self.lightningDetails = lightningDetails
            self.errors = errors
        }
    }
}

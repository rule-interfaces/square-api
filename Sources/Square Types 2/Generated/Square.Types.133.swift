public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveMerchantResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var merchant: Square.Merchant?

        public init(errors: [Square.Error]? = nil, merchant: Square.Merchant? = nil) {
            self.errors = errors
            self.merchant = merchant
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveLocationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var locationSettings: Square.CheckoutLocationSettings?

        public init(errors: [Square.Error]? = nil, locationSettings: Square.CheckoutLocationSettings? = nil) {
            self.errors = errors
            self.locationSettings = locationSettings
        }
    }
}

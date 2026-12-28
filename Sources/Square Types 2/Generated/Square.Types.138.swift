public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMerchantSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var merchantSettings: Square.CheckoutMerchantSettings?

        public init(errors: [Square.Error]? = nil, merchantSettings: Square.CheckoutMerchantSettings? = nil) {
            self.errors = errors
            self.merchantSettings = merchantSettings
        }
    }
}

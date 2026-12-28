public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLocationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var locationSettings: Square.CheckoutLocationSettings?

        public init(errors: [Square.Error]? = nil, locationSettings: Square.CheckoutLocationSettings? = nil) {
            self.errors = errors
            self.locationSettings = locationSettings
        }
    }
}

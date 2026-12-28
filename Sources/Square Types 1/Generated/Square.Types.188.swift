public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceCheckoutOptions: Hashable, Sendable, JSON.Coded {
        public var deviceId: String
        public var skipReceiptScreen: Bool?
        public var collectSignature: Bool?
        public var tipSettings: Square.TipSettings?
        public var showItemizedCart: Bool?
        public var allowAutoCardSurcharge: Bool?

        public init(
            deviceId: String,
            skipReceiptScreen: Bool? = nil,
            collectSignature: Bool? = nil,
            tipSettings: Square.TipSettings? = nil,
            showItemizedCart: Bool? = nil,
            allowAutoCardSurcharge: Bool? = nil
        ) {
            self.deviceId = deviceId
            self.skipReceiptScreen = skipReceiptScreen
            self.collectSignature = collectSignature
            self.tipSettings = tipSettings
            self.showItemizedCart = showItemizedCart
            self.allowAutoCardSurcharge = allowAutoCardSurcharge
        }
    }
}

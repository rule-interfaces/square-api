public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutLocationSettingsTipping: Hashable, Sendable, JSON.Coded {
        public var percentages: [Int64]?
        public var smartTippingEnabled: Bool?
        public var defaultPercent: Int64?
        public var smartTips: [Square.Money]?
        public var defaultSmartTip: Square.Money?

        public init(percentages: [Int64]? = nil, smartTippingEnabled: Bool? = nil, defaultPercent: Int64? = nil, smartTips: [Square.Money]? = nil, defaultSmartTip: Square.Money? = nil) {
            self.percentages = percentages
            self.smartTippingEnabled = smartTippingEnabled
            self.defaultPercent = defaultPercent
            self.smartTips = smartTips
            self.defaultSmartTip = defaultSmartTip
        }
    }
}

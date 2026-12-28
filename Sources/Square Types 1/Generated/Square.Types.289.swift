public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TipSettings: Hashable, Sendable, JSON.Coded {
        public var allowTipping: Bool?
        public var separateTipScreen: Bool?
        public var customTipField: Bool?
        public var tipPercentages: [Int64]?
        public var smartTipping: Bool?

        public init(allowTipping: Bool? = nil, separateTipScreen: Bool? = nil, customTipField: Bool? = nil, tipPercentages: [Int64]? = nil, smartTipping: Bool? = nil) {
            self.allowTipping = allowTipping
            self.separateTipScreen = separateTipScreen
            self.customTipField = customTipField
            self.tipPercentages = tipPercentages
            self.smartTipping = smartTipping
        }
    }
}

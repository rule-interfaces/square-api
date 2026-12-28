public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReturnTip: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var appliedMoney: Square.Money?
        public var sourceTenderUid: String?
        public var sourceTenderId: String?

        public init(uid: String? = nil, appliedMoney: Square.Money? = nil, sourceTenderUid: String? = nil, sourceTenderId: String? = nil) {
            self.uid = uid
            self.appliedMoney = appliedMoney
            self.sourceTenderUid = sourceTenderUid
            self.sourceTenderId = sourceTenderId
        }
    }
}

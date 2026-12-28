public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemAppliedServiceCharge: Hashable, Sendable, JSON.Coded {
        public var serviceChargeUid: String
        public var uid: String?
        public var appliedMoney: Square.Money?

        public init(serviceChargeUid: String, uid: String? = nil, appliedMoney: Square.Money? = nil) {
            self.serviceChargeUid = serviceChargeUid
            self.uid = uid
            self.appliedMoney = appliedMoney
        }
    }
}

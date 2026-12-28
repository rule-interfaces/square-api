public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePaymentLinkResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var id: String?
        public var cancelledOrderId: String?

        public init(errors: [Square.Error]? = nil, id: String? = nil, cancelledOrderId: String? = nil) {
            self.errors = errors
            self.id = id
            self.cancelledOrderId = cancelledOrderId
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReward: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rewardTierId: String

        public init(id: String, rewardTierId: String) {
            self.id = id
            self.rewardTierId = rewardTierId
        }
    }
}

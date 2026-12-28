public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSource: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phase: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var ordinal: Int64?
        public var orderTemplateId: String?
        public var planPhaseUid: String?

        public init(uid: String? = nil, ordinal: Int64? = nil, orderTemplateId: String? = nil, planPhaseUid: String? = nil) {
            self.uid = uid
            self.ordinal = ordinal
            self.orderTemplateId = orderTemplateId
            self.planPhaseUid = planPhaseUid
        }
    }
}

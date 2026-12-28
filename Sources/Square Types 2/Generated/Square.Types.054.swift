public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDisputesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var disputes: [Square.Dispute]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, disputes: [Square.Dispute]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.disputes = disputes
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveDisputeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var dispute: Square.Dispute?

        public init(errors: [Square.Error]? = nil, dispute: Square.Dispute? = nil) {
            self.errors = errors
            self.dispute = dispute
        }
    }
}

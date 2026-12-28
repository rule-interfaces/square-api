public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSnippetResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSwapPlanResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var affectedSubscriptions: Int64?

        public init(errors: [Square.Error]? = nil, affectedSubscriptions: Int64? = nil) {
            self.errors = errors
            self.affectedSubscriptions = affectedSubscriptions
        }
    }
}

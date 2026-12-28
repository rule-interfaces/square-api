public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSitesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var sites: [Square.Site]?

        public init(errors: [Square.Error]? = nil, sites: [Square.Site]? = nil) {
            self.errors = errors
            self.sites = sites
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSubscriptionsQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.SearchSubscriptionsFilter?

        public init(filter: Square.SearchSubscriptionsFilter? = nil) {
            self.filter = filter
        }
    }
}

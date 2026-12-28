public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDeleteCustomersResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [String: Square.DeleteCustomerResponse]?
        public var errors: [Square.Error]?

        public init(responses: [String: Square.DeleteCustomerResponse]? = nil, errors: [Square.Error]? = nil) {
            self.responses = responses
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRetrieveCustomersResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [String: Square.RetrieveCustomerResponse]?
        public var errors: [Square.Error]?

        public init(responses: [String: Square.RetrieveCustomerResponse]? = nil, errors: [Square.Error]? = nil) {
            self.responses = responses
            self.errors = errors
        }
    }
}

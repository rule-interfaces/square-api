public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveChannelResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var channel: Square.Channel?

        public init(errors: [Square.Error]? = nil, channel: Square.Channel? = nil) {
            self.errors = errors
            self.channel = channel
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkCreateCustomersResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [String: Square.CreateCustomerResponse]?
        public var errors: [Square.Error]?

        public init(responses: [String: Square.CreateCustomerResponse]? = nil, errors: [Square.Error]? = nil) {
            self.responses = responses
            self.errors = errors
        }
    }
}

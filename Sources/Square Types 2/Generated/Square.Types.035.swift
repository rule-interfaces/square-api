public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRetrieveChannelsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var responses: [String: Square.RetrieveChannelResponse]?

        public init(errors: [Square.Error]? = nil, responses: [String: Square.RetrieveChannelResponse]? = nil) {
            self.errors = errors
            self.responses = responses
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListChannelsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var channels: [Square.Channel]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, channels: [Square.Channel]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.channels = channels
            self.cursor = cursor
        }
    }
}

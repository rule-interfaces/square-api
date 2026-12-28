public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchEventsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var events: [Square.Event]?
        public var metadata: [Square.EventMetadata]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, events: [Square.Event]? = nil, metadata: [Square.EventMetadata]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.events = events
            self.metadata = metadata
            self.cursor = cursor
        }
    }
}

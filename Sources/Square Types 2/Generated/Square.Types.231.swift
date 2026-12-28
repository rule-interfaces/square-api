public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookEventTypesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var eventTypes: [String]?
        public var metadata: [Square.EventTypeMetadata]?

        public init(errors: [Square.Error]? = nil, eventTypes: [String]? = nil, metadata: [Square.EventTypeMetadata]? = nil) {
            self.errors = errors
            self.eventTypes = eventTypes
            self.metadata = metadata
        }
    }
}

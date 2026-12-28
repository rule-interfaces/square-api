public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventMetadata: Hashable, Sendable, JSON.Coded {
        public var eventId: String?
        public var apiVersion: String?

        public init(eventId: String? = nil, apiVersion: String? = nil) {
            self.eventId = eventId
            self.apiVersion = apiVersion
        }
    }
}

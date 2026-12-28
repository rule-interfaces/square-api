public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTypeMetadata: Hashable, Sendable, JSON.Coded {
        public var eventType: String?
        public var apiVersionIntroduced: String?
        public var releaseStatus: String?

        public init(eventType: String? = nil, apiVersionIntroduced: String? = nil, releaseStatus: String? = nil) {
            self.eventType = eventType
            self.apiVersionIntroduced = apiVersionIntroduced
            self.releaseStatus = releaseStatus
        }
    }
}

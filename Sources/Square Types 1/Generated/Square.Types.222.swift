public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventData: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var deleted: Bool?
        public var object: JSON?

        public init(type: String? = nil, id: String? = nil, deleted: Bool? = nil, object: JSON? = nil) {
            self.type = type
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

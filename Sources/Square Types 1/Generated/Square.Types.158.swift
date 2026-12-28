public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutLocationSettingsPolicy: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var title: String?
        public var description: String?

        public init(uid: String? = nil, title: String? = nil, description: String? = nil) {
            self.uid = uid
            self.title = title
            self.description = description
        }
    }
}

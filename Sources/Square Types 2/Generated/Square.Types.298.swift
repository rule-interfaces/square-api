public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureOptions: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var body: String
        public var signature: [Square.SignatureImage]?

        public init(title: String, body: String, signature: [Square.SignatureImage]? = nil) {
            self.title = title
            self.body = body
            self.signature = signature
        }
    }
}

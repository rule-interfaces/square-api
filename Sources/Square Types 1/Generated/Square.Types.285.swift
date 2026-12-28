public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureImage: Hashable, Sendable, JSON.Coded {
        public var imageType: String?
        public var data: String?

        public init(imageType: String? = nil, data: String? = nil) {
            self.imageType = imageType
            self.data = data
        }
    }
}

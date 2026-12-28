public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRetrieveVendorsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var responses: [String: Square.RetrieveVendorResponse]?

        public init(errors: [Square.Error]? = nil, responses: [String: Square.RetrieveVendorResponse]? = nil) {
            self.errors = errors
            self.responses = responses
        }
    }
}

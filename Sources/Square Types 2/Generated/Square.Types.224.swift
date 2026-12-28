public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkCreateVendorsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var responses: [String: Square.CreateVendorResponse]?

        public init(errors: [Square.Error]? = nil, responses: [String: Square.CreateVendorResponse]? = nil) {
            self.errors = errors
            self.responses = responses
        }
    }
}

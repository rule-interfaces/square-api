public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpdateVendorsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var responses: [String: Square.UpdateVendorResponse]?

        public init(errors: [Square.Error]? = nil, responses: [String: Square.UpdateVendorResponse]? = nil) {
            self.errors = errors
            self.responses = responses
        }
    }
}

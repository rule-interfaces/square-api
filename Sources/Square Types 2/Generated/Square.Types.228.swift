public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVendorResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var vendor: Square.Vendor?

        public init(errors: [Square.Error]? = nil, vendor: Square.Vendor? = nil) {
            self.errors = errors
            self.vendor = vendor
        }
    }
}

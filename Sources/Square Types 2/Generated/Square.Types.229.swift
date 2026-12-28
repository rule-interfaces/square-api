public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVendorsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var vendors: [Square.Vendor]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, vendors: [Square.Vendor]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.vendors = vendors
            self.cursor = cursor
        }
    }
}

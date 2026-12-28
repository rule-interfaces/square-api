public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrderQuery: Hashable, Sendable, JSON.Coded {
        public var filter: Square.TransferOrderFilter?
        public var sort: Square.TransferOrderSort?

        public init(filter: Square.TransferOrderFilter? = nil, sort: Square.TransferOrderSort? = nil) {
            self.filter = filter
            self.sort = sort
        }
    }
}

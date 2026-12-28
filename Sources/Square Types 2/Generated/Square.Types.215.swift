public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTransferOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var transferOrders: [Square.TransferOrder]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(transferOrders: [Square.TransferOrder]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.transferOrders = transferOrders
            self.cursor = cursor
            self.errors = errors
        }
    }
}

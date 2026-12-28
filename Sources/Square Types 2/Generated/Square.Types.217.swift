public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveTransferOrderResponse: Hashable, Sendable, JSON.Coded {
        public var transferOrder: Square.TransferOrder?
        public var errors: [Square.Error]?

        public init(transferOrder: Square.TransferOrder? = nil, errors: [Square.Error]? = nil) {
            self.transferOrder = transferOrder
            self.errors = errors
        }
    }
}

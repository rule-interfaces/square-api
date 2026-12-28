public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelTransferOrderResponse: Hashable, Sendable, JSON.Coded {
        public var transferOrder: Square.TransferOrder?
        public var errors: [Square.Error]?

        public init(transferOrder: Square.TransferOrder? = nil, errors: [Square.Error]? = nil) {
            self.transferOrder = transferOrder
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrderGoodsReceipt: Hashable, Sendable, JSON.Coded {
        public var lineItems: [Square.TransferOrderGoodsReceiptLineItem]?

        public init(lineItems: [Square.TransferOrderGoodsReceiptLineItem]? = nil) {
            self.lineItems = lineItems
        }
    }
}

public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferOrders: TransferOrders.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts3.TransferOrders.Search { get }
            func create(_ request: SquareContracts3.TransferOrders.Request.Create) async throws(Square.Failure) -> Square.CreateTransferOrderResponse
            func get(transferOrderId: String) async throws(Square.Failure) -> Square.RetrieveTransferOrderResponse
            func update(transferOrderId: String, _ request: SquareContracts3.TransferOrders.Request.Update) async throws(Square.Failure) -> Square.UpdateTransferOrderResponse
            func delete(transferOrderId: String, _ query: SquareContracts3.TransferOrders.Request.DeleteQuery) async throws(Square.Failure) -> Square.DeleteTransferOrderResponse
            func cancel(transferOrderId: String, _ request: SquareContracts3.TransferOrders.Request.Cancel) async throws(Square.Failure) -> Square.CancelTransferOrderResponse
            func receive(transferOrderId: String, _ request: SquareContracts3.TransferOrders.Request.Receive) async throws(Square.Failure) -> Square.ReceiveTransferOrderResponse
            func start(transferOrderId: String, _ request: SquareContracts3.TransferOrders.Request.Start) async throws(Square.Failure) -> Square.StartTransferOrderResponse
        }
    }
}

extension SquareContracts3.TransferOrders: HTTP.Interface {}

extension SquareContracts3.TransferOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/transfer-orders"
        HTTP.Body.json(SquareContracts3.TransferOrders.Request.Create.self)
    }
}

extension SquareContracts3.TransferOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/transfer-orders"
        \.transferOrderId
    }
}

extension SquareContracts3.TransferOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/transfer-orders"
        \.transferOrderId
        HTTP.Body.json(SquareContracts3.TransferOrders.Request.Update.self)
    }
}

extension SquareContracts3.TransferOrders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/transfer-orders"
        \.transferOrderId
        HTTP.Query.form(SquareContracts3.TransferOrders.Request.DeleteQuery.self)
    }
}

extension SquareContracts3.TransferOrders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/transfer-orders"
        \.transferOrderId
        "cancel"
        HTTP.Body.json(SquareContracts3.TransferOrders.Request.Cancel.self)
    }
}

extension SquareContracts3.TransferOrders.Receive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/transfer-orders"
        \.transferOrderId
        "receive"
        HTTP.Body.json(SquareContracts3.TransferOrders.Request.Receive.self)
    }
}

extension SquareContracts3.TransferOrders.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/transfer-orders"
        \.transferOrderId
        "start"
        HTTP.Body.json(SquareContracts3.TransferOrders.Request.Start.self)
    }
}

extension SquareContracts3.TransferOrders {
    public enum Request {}
}

extension SquareContracts3.TransferOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var transferOrder: Square.CreateTransferOrderData

        public init(idempotencyKey: String, transferOrder: Square.CreateTransferOrderData) {
            self.idempotencyKey = idempotencyKey
            self.transferOrder = transferOrder
        }
    }
}

extension SquareContracts3.TransferOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var transferOrder: Square.UpdateTransferOrderData
        public var version: Int64?

        public init(idempotencyKey: String, transferOrder: Square.UpdateTransferOrderData, version: Int64? = nil) {
            self.idempotencyKey = idempotencyKey
            self.transferOrder = transferOrder
            self.version = version
        }
    }
}

extension SquareContracts3.TransferOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
        }
    }
}

extension SquareContracts3.TransferOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var version: Int64?

        public init(idempotencyKey: String, version: Int64? = nil) {
            self.idempotencyKey = idempotencyKey
            self.version = version
        }
    }
}

extension SquareContracts3.TransferOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Receive: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var receipt: Square.TransferOrderGoodsReceipt
        public var version: Int64?

        public init(idempotencyKey: String, receipt: Square.TransferOrderGoodsReceipt, version: Int64? = nil) {
            self.idempotencyKey = idempotencyKey
            self.receipt = receipt
            self.version = version
        }
    }
}

extension SquareContracts3.TransferOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var version: Int64?

        public init(idempotencyKey: String, version: Int64? = nil) {
            self.idempotencyKey = idempotencyKey
            self.version = version
        }
    }
}

public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1

extension SquareContracts3.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Payments.Cancel.Request.Create) async throws(Square.Failure) -> Square.CancelPaymentByIdempotencyKeyResponse
        }
    }
}

extension SquareContracts3.Payments.Cancel: HTTP.Interface {}

extension SquareContracts3.Payments.Cancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/payments/cancel"
        HTTP.Body.json(SquareContracts3.Payments.Cancel.Request.Create.self)
    }
}

extension SquareContracts3.Payments.Cancel {
    public enum Request {}
}

extension SquareContracts3.Payments.Cancel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

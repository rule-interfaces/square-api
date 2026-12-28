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

extension SquareContracts3.OnlineCheckout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentLinks: PaymentLinks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts3.OnlineCheckout.PaymentLinks.Request.ListQuery) async throws(Square.Failure) -> Square.ListPaymentLinksResponse
            func create(_ request: SquareContracts3.OnlineCheckout.PaymentLinks.Request.Create) async throws(Square.Failure) -> Square.CreatePaymentLinkResponse
            func get(id: String) async throws(Square.Failure) -> Square.RetrievePaymentLinkResponse
            func update(id: String, _ request: SquareContracts3.OnlineCheckout.PaymentLinks.Request.Update) async throws(Square.Failure) -> Square.UpdatePaymentLinkResponse
            func delete(id: String) async throws(Square.Failure) -> Square.DeletePaymentLinkResponse
        }
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks: HTTP.Interface {}

extension SquareContracts3.OnlineCheckout.PaymentLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/online-checkout/payment-links"
        HTTP.Query.form(SquareContracts3.OnlineCheckout.PaymentLinks.Request.ListQuery.self)
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/online-checkout/payment-links"
        HTTP.Body.json(SquareContracts3.OnlineCheckout.PaymentLinks.Request.Create.self)
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/online-checkout/payment-links"
        \.id
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/online-checkout/payment-links"
        \.id
        HTTP.Body.json(SquareContracts3.OnlineCheckout.PaymentLinks.Request.Update.self)
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/online-checkout/payment-links"
        \.id
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks {
    public enum Request {}
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?

        public init(cursor: String? = nil, limit: Int64? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?
        public var description: String?
        public var quickPay: Square.QuickPay?
        public var order: Square.Order?
        public var checkoutOptions: Square.CheckoutOptions?
        public var prePopulatedData: Square.PrePopulatedData?
        public var paymentNote: String?

        @inline(never)
        public init(
            idempotencyKey: String? = nil,
            description: String? = nil,
            quickPay: Square.QuickPay? = nil,
            order: Square.Order? = nil,
            checkoutOptions: Square.CheckoutOptions? = nil,
            prePopulatedData: Square.PrePopulatedData? = nil,
            paymentNote: String? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.description = description
            self.quickPay = quickPay
            self.order = order
            self.checkoutOptions = checkoutOptions
            self.prePopulatedData = prePopulatedData
            self.paymentNote = paymentNote
        }
    }
}

extension SquareContracts3.OnlineCheckout.PaymentLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var paymentLink: Square.PaymentLink

        @inline(never)
        public init(paymentLink: Square.PaymentLink) {
            self.paymentLink = paymentLink
        }
    }
}

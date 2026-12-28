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

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts2.Invoices.Search { get }
            var attachments: SquareContracts2.Invoices.Attachments { get }
            func list(_ query: SquareContracts2.Invoices.Request.ListQuery) async throws(Square.Failure) -> Square.ListInvoicesResponse
            func create(_ request: SquareContracts2.Invoices.Request.Create) async throws(Square.Failure) -> Square.CreateInvoiceResponse
            func get(invoiceId: String) async throws(Square.Failure) -> Square.GetInvoiceResponse
            func update(invoiceId: String, _ request: SquareContracts2.Invoices.Request.Update) async throws(Square.Failure) -> Square.UpdateInvoiceResponse
            func delete(invoiceId: String, _ query: SquareContracts2.Invoices.Request.DeleteQuery) async throws(Square.Failure) -> Square.DeleteInvoiceResponse
            func cancel(invoiceId: String, _ request: SquareContracts2.Invoices.Request.Cancel) async throws(Square.Failure) -> Square.CancelInvoiceResponse
            func publish(invoiceId: String, _ request: SquareContracts2.Invoices.Request.Publish) async throws(Square.Failure) -> Square.PublishInvoiceResponse
        }
    }
}

extension SquareContracts2.Invoices: HTTP.Interface {}

extension SquareContracts2.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoices"
        HTTP.Query.form(SquareContracts2.Invoices.Request.ListQuery.self)
    }
}

extension SquareContracts2.Invoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoices"
        HTTP.Body.json(SquareContracts2.Invoices.Request.Create.self)
    }
}

extension SquareContracts2.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoices"
        \.invoiceId
    }
}

extension SquareContracts2.Invoices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/invoices"
        \.invoiceId
        HTTP.Body.json(SquareContracts2.Invoices.Request.Update.self)
    }
}

extension SquareContracts2.Invoices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/invoices"
        \.invoiceId
        HTTP.Query.form(SquareContracts2.Invoices.Request.DeleteQuery.self)
    }
}

extension SquareContracts2.Invoices.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoices"
        \.invoiceId
        "cancel"
        HTTP.Body.json(SquareContracts2.Invoices.Request.Cancel.self)
    }
}

extension SquareContracts2.Invoices.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoices"
        \.invoiceId
        "publish"
        HTTP.Body.json(SquareContracts2.Invoices.Request.Publish.self)
    }
}

extension SquareContracts2.Invoices {
    public enum Request {}
}

extension SquareContracts2.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String
        public var cursor: String?
        public var limit: Int64?

        public init(locationId: String, cursor: String? = nil, limit: Int64? = nil) {
            self.locationId = locationId
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts2.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var invoice: Square.Invoice
        public var idempotencyKey: String?

        @inline(never)
        public init(invoice: Square.Invoice, idempotencyKey: String? = nil) {
            self.invoice = invoice
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var invoice: Square.Invoice
        public var idempotencyKey: String?
        public var fieldsToClear: [String]?

        @inline(never)
        public init(invoice: Square.Invoice, idempotencyKey: String? = nil, fieldsToClear: [String]? = nil) {
            self.invoice = invoice
            self.idempotencyKey = idempotencyKey
            self.fieldsToClear = fieldsToClear
        }
    }
}

extension SquareContracts2.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
        }
    }
}

extension SquareContracts2.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension SquareContracts2.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var idempotencyKey: String?

        public init(version: Int64, idempotencyKey: String? = nil) {
            self.version = version
            self.idempotencyKey = idempotencyKey
        }
    }
}

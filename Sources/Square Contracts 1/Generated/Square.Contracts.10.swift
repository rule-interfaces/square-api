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

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BankAccounts: BankAccounts.Interface, Sendable {
        public protocol Interface {
            var byV1Id: SquareContracts1.BankAccounts.ByV1Id { get }
            func list(_ query: SquareContracts1.BankAccounts.Request.ListQuery) async throws(Square.Failure) -> Square.ListBankAccountsResponse
            func create(_ request: SquareContracts1.BankAccounts.Request.Create) async throws(Square.Failure) -> Square.CreateBankAccountResponse
            func get(bankAccountId: String) async throws(Square.Failure) -> Square.GetBankAccountResponse
            func disable(bankAccountId: String) async throws(Square.Failure) -> Square.DisableBankAccountResponse
        }
    }
}

extension SquareContracts1.BankAccounts: HTTP.Interface {}

extension SquareContracts1.BankAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bank-accounts"
        HTTP.Query.form(SquareContracts1.BankAccounts.Request.ListQuery.self)
    }
}

extension SquareContracts1.BankAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bank-accounts"
        HTTP.Body.json(SquareContracts1.BankAccounts.Request.Create.self)
    }
}

extension SquareContracts1.BankAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bank-accounts"
        \.bankAccountId
    }
}

extension SquareContracts1.BankAccounts.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bank-accounts"
        \.bankAccountId
        "disable"
    }
}

extension SquareContracts1.BankAccounts {
    public enum Request {}
}

extension SquareContracts1.BankAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var locationId: String?
        public var customerId: String?

        public init(cursor: String? = nil, limit: Int64? = nil, locationId: String? = nil, customerId: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.locationId = locationId
            self.customerId = customerId
        }
    }
}

extension SquareContracts1.BankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var sourceId: String
        public var customerId: String?

        public init(idempotencyKey: String, sourceId: String, customerId: String? = nil) {
            self.idempotencyKey = idempotencyKey
            self.sourceId = sourceId
            self.customerId = customerId
        }
    }
}

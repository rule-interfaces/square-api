public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var bulkCreate: SquareContracts1.Customers.BulkCreate { get }
            var bulkDelete: SquareContracts1.Customers.BulkDelete { get }
            var bulkRetrieve: SquareContracts1.Customers.BulkRetrieve { get }
            var bulkUpdate: SquareContracts1.Customers.BulkUpdate { get }
            var customAttributeDefinitions: SquareContracts1.Customers.CustomAttributeDefinitions { get }
            var customAttributes: SquareContracts1.Customers.CustomAttributes { get }
            var groups: SquareContracts1.Customers.Groups { get }
            var search: SquareContracts1.Customers.Search { get }
            var segments: SquareContracts1.Customers.Segments { get }
            var cards: SquareContracts1.Customers.Cards { get }
            func list(_ query: SquareContracts1.Customers.Request.ListQuery) async throws(Square.Failure) -> Square.ListCustomersResponse
            func create(_ request: SquareContracts1.Customers.Request.Create) async throws(Square.Failure) -> Square.CreateCustomerResponse
            func get(customerId: String) async throws(Square.Failure) -> Square.RetrieveCustomerResponse
            func update(customerId: String, _ request: SquareContracts1.Customers.Request.Update) async throws(Square.Failure) -> Square.UpdateCustomerResponse
            func delete(customerId: String, _ query: SquareContracts1.Customers.Request.DeleteQuery) async throws(Square.Failure) -> Square.DeleteCustomerResponse
        }
    }
}

extension SquareContracts1.Customers: HTTP.Interface {}

extension SquareContracts1.Customers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/customers"
        HTTP.Query.form(SquareContracts1.Customers.Request.ListQuery.self)
    }
}

extension SquareContracts1.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers"
        HTTP.Body.json(SquareContracts1.Customers.Request.Create.self)
    }
}

extension SquareContracts1.Customers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/customers/custom-attribute-definitions", "v2/customers/groups", "v2/customers/segments")
        "v2/customers"
        \.customerId
    }
}

extension SquareContracts1.Customers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/customers"
        \.customerId
        HTTP.Body.json(SquareContracts1.Customers.Request.Update.self)
    }
}

extension SquareContracts1.Customers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/customers"
        \.customerId
        HTTP.Query.form(SquareContracts1.Customers.Request.DeleteQuery.self)
    }
}

extension SquareContracts1.Customers {
    public enum Request {}
}

extension SquareContracts1.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var sortField: SquareContracts1.Customers.Request.ListQuery.SortField?
        public var sortOrder: SquareContracts1.Customers.Request.ListQuery.SortOrder?
        public var count: Bool?

        public init(
            cursor: String? = nil,
            limit: Int64? = nil,
            sortField: SquareContracts1.Customers.Request.ListQuery.SortField? = nil,
            sortOrder: SquareContracts1.Customers.Request.ListQuery.SortOrder? = nil,
            count: Bool? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.sortField = sortField
            self.sortOrder = sortOrder
            self.count = count
        }
    }
}

extension SquareContracts1.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?
        public var givenName: String?
        public var familyName: String?
        public var companyName: String?
        public var nickname: String?
        public var emailAddress: String?
        public var address: Square.Address?
        public var phoneNumber: String?
        public var referenceId: String?
        public var note: String?
        public var birthday: String?
        public var taxIds: Square.CustomerTaxIds?

        public init(
            idempotencyKey: String? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            companyName: String? = nil,
            nickname: String? = nil,
            emailAddress: String? = nil,
            address: Square.Address? = nil,
            phoneNumber: String? = nil,
            referenceId: String? = nil,
            note: String? = nil,
            birthday: String? = nil,
            taxIds: Square.CustomerTaxIds? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.givenName = givenName
            self.familyName = familyName
            self.companyName = companyName
            self.nickname = nickname
            self.emailAddress = emailAddress
            self.address = address
            self.phoneNumber = phoneNumber
            self.referenceId = referenceId
            self.note = note
            self.birthday = birthday
            self.taxIds = taxIds
        }
    }
}

extension SquareContracts1.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var familyName: String?
        public var companyName: String?
        public var nickname: String?
        public var emailAddress: String?
        public var address: Square.Address?
        public var phoneNumber: String?
        public var referenceId: String?
        public var note: String?
        public var birthday: String?
        public var version: Int64?
        public var taxIds: Square.CustomerTaxIds?

        public init(
            givenName: String? = nil,
            familyName: String? = nil,
            companyName: String? = nil,
            nickname: String? = nil,
            emailAddress: String? = nil,
            address: Square.Address? = nil,
            phoneNumber: String? = nil,
            referenceId: String? = nil,
            note: String? = nil,
            birthday: String? = nil,
            version: Int64? = nil,
            taxIds: Square.CustomerTaxIds? = nil
        ) {
            self.givenName = givenName
            self.familyName = familyName
            self.companyName = companyName
            self.nickname = nickname
            self.emailAddress = emailAddress
            self.address = address
            self.phoneNumber = phoneNumber
            self.referenceId = referenceId
            self.note = note
            self.birthday = birthday
            self.version = version
            self.taxIds = taxIds
        }
    }
}

extension SquareContracts1.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
        }
    }
}

extension SquareContracts1.Customers.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension SquareContracts1.Customers.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts1.Customers.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default` = "DEFAULT"
        case createdAt = "CREATED_AT"
    }
}

extension SquareContracts1.Customers.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

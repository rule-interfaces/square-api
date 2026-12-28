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

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Customers.Groups.Request.ListQuery) async throws(Square.Failure) -> Square.ListCustomerGroupsResponse
            func create(_ request: SquareContracts1.Customers.Groups.Request.Create) async throws(Square.Failure) -> Square.CreateCustomerGroupResponse
            func get(groupId: String) async throws(Square.Failure) -> Square.RetrieveCustomerGroupResponse
            func update(groupId: String, _ request: SquareContracts1.Customers.Groups.Request.Update) async throws(Square.Failure) -> Square.UpdateCustomerGroupResponse
            func delete(groupId: String) async throws(Square.Failure) -> Square.DeleteCustomerGroupResponse
            func add(customerId: String, groupId: String) async throws(Square.Failure) -> Square.AddGroupToCustomerResponse
            func delete(customerId: String, groupId: String) async throws(Square.Failure) -> Square.RemoveGroupFromCustomerResponse
        }
    }
}

extension SquareContracts1.Customers.Groups: HTTP.Interface {}

extension SquareContracts1.Customers.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/customers/groups"
        HTTP.Query.form(SquareContracts1.Customers.Groups.Request.ListQuery.self)
    }
}

extension SquareContracts1.Customers.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers/groups"
        HTTP.Body.json(SquareContracts1.Customers.Groups.Request.Create.self)
    }
}

extension SquareContracts1.Customers.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/customers/groups"
        \.groupId
    }
}

extension SquareContracts1.Customers.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/customers/groups"
        \.groupId
        HTTP.Body.json(SquareContracts1.Customers.Groups.Request.Update.self)
    }
}

extension SquareContracts1.Customers.Groups.DeleteGroupId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/customers/groups"
        \.groupId
    }
}

extension SquareContracts1.Customers.Groups.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/customers"
        \.customerId
        "groups"
        \.groupId
    }
}

extension SquareContracts1.Customers.Groups.DeleteCustomerId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/customers"
        \.customerId
        "groups"
        \.groupId
    }
}

extension SquareContracts1.Customers.Groups {
    public enum Request {}
}

extension SquareContracts1.Customers.Groups.Request {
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

extension SquareContracts1.Customers.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var group: Square.CustomerGroup
        public var idempotencyKey: String?

        public init(group: Square.CustomerGroup, idempotencyKey: String? = nil) {
            self.group = group
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts1.Customers.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var group: Square.CustomerGroup

        public init(group: Square.CustomerGroup) {
            self.group = group
        }
    }
}

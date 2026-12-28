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

extension SquareContracts2.Labor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BreakTypes: BreakTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts2.Labor.BreakTypes.Request.ListQuery) async throws(Square.Failure) -> Square.ListBreakTypesResponse
            func create(_ request: SquareContracts2.Labor.BreakTypes.Request.Create) async throws(Square.Failure) -> Square.CreateBreakTypeResponse
            func get(id: String) async throws(Square.Failure) -> Square.GetBreakTypeResponse
            func update(id: String, _ request: SquareContracts2.Labor.BreakTypes.Request.Update) async throws(Square.Failure) -> Square.UpdateBreakTypeResponse
            func delete(id: String) async throws(Square.Failure) -> Square.DeleteBreakTypeResponse
        }
    }
}

extension SquareContracts2.Labor.BreakTypes: HTTP.Interface {}

extension SquareContracts2.Labor.BreakTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/break-types"
        HTTP.Query.form(SquareContracts2.Labor.BreakTypes.Request.ListQuery.self)
    }
}

extension SquareContracts2.Labor.BreakTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/labor/break-types"
        HTTP.Body.json(SquareContracts2.Labor.BreakTypes.Request.Create.self)
    }
}

extension SquareContracts2.Labor.BreakTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/break-types"
        \.id
    }
}

extension SquareContracts2.Labor.BreakTypes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/labor/break-types"
        \.id
        HTTP.Body.json(SquareContracts2.Labor.BreakTypes.Request.Update.self)
    }
}

extension SquareContracts2.Labor.BreakTypes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/labor/break-types"
        \.id
    }
}

extension SquareContracts2.Labor.BreakTypes {
    public enum Request {}
}

extension SquareContracts2.Labor.BreakTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locationId: String?
        public var limit: Int64?
        public var cursor: String?

        public init(locationId: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.locationId = locationId
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SquareContracts2.Labor.BreakTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var breakType: Square.BreakType
        public var idempotencyKey: String?

        public init(breakType: Square.BreakType, idempotencyKey: String? = nil) {
            self.breakType = breakType
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Labor.BreakTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var breakType: Square.BreakType

        public init(breakType: Square.BreakType) {
            self.breakType = breakType
        }
    }
}

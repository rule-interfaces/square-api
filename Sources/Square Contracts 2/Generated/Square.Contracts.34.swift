public import HTTP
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
    public struct Shifts: Shifts.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts2.Labor.Shifts.Search { get }
            func create(_ request: SquareContracts2.Labor.Shifts.Request.Create) async throws(Square.Failure) -> Square.CreateShiftResponse
            func get(id: String) async throws(Square.Failure) -> Square.GetShiftResponse
            func update(id: String, _ request: SquareContracts2.Labor.Shifts.Request.Update) async throws(Square.Failure) -> Square.UpdateShiftResponse
            func delete(id: String) async throws(Square.Failure) -> Square.DeleteShiftResponse
        }
    }
}

extension SquareContracts2.Labor.Shifts: HTTP.Interface {}

extension SquareContracts2.Labor.Shifts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/labor/shifts"
        HTTP.Body.json(SquareContracts2.Labor.Shifts.Request.Create.self)
    }
}

extension SquareContracts2.Labor.Shifts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/shifts"
        \.id
    }
}

extension SquareContracts2.Labor.Shifts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/labor/shifts"
        \.id
        HTTP.Body.json(SquareContracts2.Labor.Shifts.Request.Update.self)
    }
}

extension SquareContracts2.Labor.Shifts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/labor/shifts"
        \.id
    }
}

extension SquareContracts2.Labor.Shifts {
    public enum Request {}
}

extension SquareContracts2.Labor.Shifts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shift: Square.Shift
        public var idempotencyKey: String?

        public init(shift: Square.Shift, idempotencyKey: String? = nil) {
            self.shift = shift
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Labor.Shifts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var shift: Square.Shift

        public init(shift: Square.Shift) {
            self.shift = shift
        }
    }
}

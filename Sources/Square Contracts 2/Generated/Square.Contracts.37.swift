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
    public struct Timecards: Timecards.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts2.Labor.Timecards.Search { get }
            func create(_ request: SquareContracts2.Labor.Timecards.Request.Create) async throws(Square.Failure) -> Square.CreateTimecardResponse
            func get(id: String) async throws(Square.Failure) -> Square.RetrieveTimecardResponse
            func update(id: String, _ request: SquareContracts2.Labor.Timecards.Request.Update) async throws(Square.Failure) -> Square.UpdateTimecardResponse
            func delete(id: String) async throws(Square.Failure) -> Square.DeleteTimecardResponse
        }
    }
}

extension SquareContracts2.Labor.Timecards: HTTP.Interface {}

extension SquareContracts2.Labor.Timecards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/labor/timecards"
        HTTP.Body.json(SquareContracts2.Labor.Timecards.Request.Create.self)
    }
}

extension SquareContracts2.Labor.Timecards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/timecards"
        \.id
    }
}

extension SquareContracts2.Labor.Timecards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/labor/timecards"
        \.id
        HTTP.Body.json(SquareContracts2.Labor.Timecards.Request.Update.self)
    }
}

extension SquareContracts2.Labor.Timecards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/labor/timecards"
        \.id
    }
}

extension SquareContracts2.Labor.Timecards {
    public enum Request {}
}

extension SquareContracts2.Labor.Timecards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timecard: Square.Timecard
        public var idempotencyKey: String?

        public init(timecard: Square.Timecard, idempotencyKey: String? = nil) {
            self.timecard = timecard
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Labor.Timecards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var timecard: Square.Timecard

        public init(timecard: Square.Timecard) {
            self.timecard = timecard
        }
    }
}

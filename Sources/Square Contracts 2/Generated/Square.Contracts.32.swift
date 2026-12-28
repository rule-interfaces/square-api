public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts2.Labor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScheduledShifts: ScheduledShifts.Interface, Sendable {
        public protocol Interface {
            var bulkPublish: SquareContracts2.Labor.ScheduledShifts.BulkPublish { get }
            var search: SquareContracts2.Labor.ScheduledShifts.Search { get }
            func create(_ request: SquareContracts2.Labor.ScheduledShifts.Request.Create) async throws(Square.Failure) -> Square.CreateScheduledShiftResponse
            func get(id: String) async throws(Square.Failure) -> Square.RetrieveScheduledShiftResponse
            func update(id: String, _ request: SquareContracts2.Labor.ScheduledShifts.Request.Update) async throws(Square.Failure) -> Square.UpdateScheduledShiftResponse
            func publish(id: String, _ request: SquareContracts2.Labor.ScheduledShifts.Request.Publish) async throws(Square.Failure) -> Square.PublishScheduledShiftResponse
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts: HTTP.Interface {}

extension SquareContracts2.Labor.ScheduledShifts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/labor/scheduled-shifts"
        HTTP.Body.json(SquareContracts2.Labor.ScheduledShifts.Request.Create.self)
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/scheduled-shifts"
        \.id
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/labor/scheduled-shifts"
        \.id
        HTTP.Body.json(SquareContracts2.Labor.ScheduledShifts.Request.Update.self)
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/labor/scheduled-shifts"
        \.id
        "publish"
        HTTP.Body.json(SquareContracts2.Labor.ScheduledShifts.Request.Publish.self)
    }
}

extension SquareContracts2.Labor.ScheduledShifts {
    public enum Request {}
}

extension SquareContracts2.Labor.ScheduledShifts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scheduledShift: Square.ScheduledShift
        public var idempotencyKey: String?

        public init(scheduledShift: Square.ScheduledShift, idempotencyKey: String? = nil) {
            self.scheduledShift = scheduledShift
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var scheduledShift: Square.ScheduledShift

        public init(scheduledShift: Square.ScheduledShift) {
            self.scheduledShift = scheduledShift
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var version: Int64?
        public var scheduledShiftNotificationAudience: SquareContracts2.Labor.ScheduledShifts.Request.Publish.ScheduledShiftNotificationAudience?

        public init(
            idempotencyKey: String,
            version: Int64? = nil,
            scheduledShiftNotificationAudience: SquareContracts2.Labor.ScheduledShifts.Request.Publish.ScheduledShiftNotificationAudience? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.version = version
            self.scheduledShiftNotificationAudience = scheduledShiftNotificationAudience
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Request.Publish.ScheduledShiftNotificationAudience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "AFFECTED": .affected
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .affected: "AFFECTED"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts.Request.Publish {
    public enum ScheduledShiftNotificationAudience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case affected
        case none
        case other(String)
    }
}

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

extension SquareContracts2.Labor.ScheduledShifts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkPublish: BulkPublish.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create) async throws(Square.Failure) -> Square.BulkPublishScheduledShiftsResponse
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts.BulkPublish: HTTP.Interface {}

extension SquareContracts2.Labor.ScheduledShifts.BulkPublish.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/labor/scheduled-shifts/bulk-publish"
        HTTP.Body.json(SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create.self)
    }
}

extension SquareContracts2.Labor.ScheduledShifts.BulkPublish {
    public enum Request {}
}

extension SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scheduledShifts: [String: Square.BulkPublishScheduledShiftsData]
        public var scheduledShiftNotificationAudience: SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create.ScheduledShiftNotificationAudience?

        public init(
            scheduledShifts: [String: Square.BulkPublishScheduledShiftsData],
            scheduledShiftNotificationAudience: SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create.ScheduledShiftNotificationAudience? = nil
        ) {
            self.scheduledShifts = scheduledShifts
            self.scheduledShiftNotificationAudience = scheduledShiftNotificationAudience
        }
    }
}

extension SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create.ScheduledShiftNotificationAudience {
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

extension SquareContracts2.Labor.ScheduledShifts.BulkPublish.Request.Create {
    public enum ScheduledShiftNotificationAudience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case affected
        case none
        case other(String)
    }
}

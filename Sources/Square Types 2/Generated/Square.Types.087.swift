public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shift: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String?
        public var employeeId: String?
        public var timezone: String?
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var wage: Square.ShiftWage?
        public var breaks: [Square.Break]?
        public var status: Square.Shift.Status?
        public var version: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var teamMemberId: String?
        public var declaredCashTipMoney: Square.Money?

        public init(
            locationId: String,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String? = nil,
            employeeId: String? = nil,
            timezone: String? = nil,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            wage: Square.ShiftWage? = nil,
            breaks: [Square.Break]? = nil,
            status: Square.Shift.Status? = nil,
            version: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            teamMemberId: String? = nil,
            declaredCashTipMoney: Square.Money? = nil
        ) {
            self.locationId = locationId
            self.startAt = startAt
            self.id = id
            self.employeeId = employeeId
            self.timezone = timezone
            self.endAt = endAt
            self.wage = wage
            self.breaks = breaks
            self.status = status
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.teamMemberId = teamMemberId
            self.declaredCashTipMoney = declaredCashTipMoney
        }
    }
}

extension Square.Shift.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Square.Shift {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}

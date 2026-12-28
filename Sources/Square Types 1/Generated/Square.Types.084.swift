public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashDrawerShiftSummary: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: Square.CashDrawerShiftSummary.State?
        public var openedAt: String?
        public var endedAt: String?
        public var closedAt: String?
        public var description: String?
        public var openedCashMoney: Square.Money?
        public var expectedCashMoney: Square.Money?
        public var closedCashMoney: Square.Money?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locationId: String?

        public init(
            id: String? = nil,
            state: Square.CashDrawerShiftSummary.State? = nil,
            openedAt: String? = nil,
            endedAt: String? = nil,
            closedAt: String? = nil,
            description: String? = nil,
            openedCashMoney: Square.Money? = nil,
            expectedCashMoney: Square.Money? = nil,
            closedCashMoney: Square.Money? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locationId: String? = nil
        ) {
            self.id = id
            self.state = state
            self.openedAt = openedAt
            self.endedAt = endedAt
            self.closedAt = closedAt
            self.description = description
            self.openedCashMoney = openedCashMoney
            self.expectedCashMoney = expectedCashMoney
            self.closedCashMoney = closedCashMoney
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.locationId = locationId
        }
    }
}

extension Square.CashDrawerShiftSummary.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "ENDED": .ended
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .ended: "ENDED"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Square.CashDrawerShiftSummary {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case ended
        case closed
        case other(String)
    }
}

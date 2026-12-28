public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashDrawerShift: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: Square.CashDrawerShift.State?
        public var openedAt: String?
        public var endedAt: String?
        public var closedAt: String?
        public var description: String?
        public var openedCashMoney: Square.Money?
        public var cashPaymentMoney: Square.Money?
        public var cashRefundsMoney: Square.Money?
        public var cashPaidInMoney: Square.Money?
        public var cashPaidOutMoney: Square.Money?
        public var expectedCashMoney: Square.Money?
        public var closedCashMoney: Square.Money?
        public var device: Square.CashDrawerDevice?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locationId: String?
        public var teamMemberIds: [String]?
        public var openingTeamMemberId: String?
        public var endingTeamMemberId: String?
        public var closingTeamMemberId: String?

        public init(
            id: String? = nil,
            state: Square.CashDrawerShift.State? = nil,
            openedAt: String? = nil,
            endedAt: String? = nil,
            closedAt: String? = nil,
            description: String? = nil,
            openedCashMoney: Square.Money? = nil,
            cashPaymentMoney: Square.Money? = nil,
            cashRefundsMoney: Square.Money? = nil,
            cashPaidInMoney: Square.Money? = nil,
            cashPaidOutMoney: Square.Money? = nil,
            expectedCashMoney: Square.Money? = nil,
            closedCashMoney: Square.Money? = nil,
            device: Square.CashDrawerDevice? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locationId: String? = nil,
            teamMemberIds: [String]? = nil,
            openingTeamMemberId: String? = nil,
            endingTeamMemberId: String? = nil,
            closingTeamMemberId: String? = nil
        ) {
            self.id = id
            self.state = state
            self.openedAt = openedAt
            self.endedAt = endedAt
            self.closedAt = closedAt
            self.description = description
            self.openedCashMoney = openedCashMoney
            self.cashPaymentMoney = cashPaymentMoney
            self.cashRefundsMoney = cashRefundsMoney
            self.cashPaidInMoney = cashPaidInMoney
            self.cashPaidOutMoney = cashPaidOutMoney
            self.expectedCashMoney = expectedCashMoney
            self.closedCashMoney = closedCashMoney
            self.device = device
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.locationId = locationId
            self.teamMemberIds = teamMemberIds
            self.openingTeamMemberId = openingTeamMemberId
            self.endingTeamMemberId = endingTeamMemberId
            self.closingTeamMemberId = closingTeamMemberId
        }
    }
}

extension Square.CashDrawerShift.State {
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

extension Square.CashDrawerShift {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case ended
        case closed
        case other(String)
    }
}

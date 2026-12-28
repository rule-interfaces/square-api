public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashDrawerShiftEvent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var eventType: Square.CashDrawerShiftEvent.EventType?
        public var eventMoney: Square.Money?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var teamMemberId: String?

        public init(
            id: String? = nil,
            eventType: Square.CashDrawerShiftEvent.EventType? = nil,
            eventMoney: Square.Money? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            teamMemberId: String? = nil
        ) {
            self.id = id
            self.eventType = eventType
            self.eventMoney = eventMoney
            self.createdAt = createdAt
            self.description = description
            self.teamMemberId = teamMemberId
        }
    }
}

extension Square.CashDrawerShiftEvent.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_SALE": .noSale
            case "CASH_TENDER_PAYMENT": .cashTenderPayment
            case "OTHER_TENDER_PAYMENT": .otherTenderPayment
            case "CASH_TENDER_CANCELLED_PAYMENT": .cashTenderCancelledPayment
            case "OTHER_TENDER_CANCELLED_PAYMENT": .otherTenderCancelledPayment
            case "CASH_TENDER_REFUND": .cashTenderRefund
            case "OTHER_TENDER_REFUND": .otherTenderRefund
            case "PAID_IN": .paidIn
            case "PAID_OUT": .paidOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noSale: "NO_SALE"
        case .cashTenderPayment: "CASH_TENDER_PAYMENT"
        case .otherTenderPayment: "OTHER_TENDER_PAYMENT"
        case .cashTenderCancelledPayment: "CASH_TENDER_CANCELLED_PAYMENT"
        case .otherTenderCancelledPayment: "OTHER_TENDER_CANCELLED_PAYMENT"
        case .cashTenderRefund: "CASH_TENDER_REFUND"
        case .otherTenderRefund: "OTHER_TENDER_REFUND"
        case .paidIn: "PAID_IN"
        case .paidOut: "PAID_OUT"
        case .other(let value): value
        }
    }
}

extension Square.CashDrawerShiftEvent {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noSale
        case cashTenderPayment
        case otherTenderPayment
        case cashTenderCancelledPayment
        case otherTenderCancelledPayment
        case cashTenderRefund
        case otherTenderRefund
        case paidIn
        case paidOut
        case other(String)
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalRefund: Hashable, Sendable, JSON.Coded {
        public var paymentId: String
        public var amountMoney: Square.Money
        public var reason: String
        public var deviceId: String
        public var id: String?
        public var refundId: String?
        public var orderId: String?
        public var deadlineDuration: String?
        public var status: String?
        public var cancelReason: Square.TerminalRefund.CancelReason?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appId: String?
        public var locationId: String?

        public init(
            paymentId: String,
            amountMoney: Square.Money,
            reason: String,
            deviceId: String,
            id: String? = nil,
            refundId: String? = nil,
            orderId: String? = nil,
            deadlineDuration: String? = nil,
            status: String? = nil,
            cancelReason: Square.TerminalRefund.CancelReason? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appId: String? = nil,
            locationId: String? = nil
        ) {
            self.paymentId = paymentId
            self.amountMoney = amountMoney
            self.reason = reason
            self.deviceId = deviceId
            self.id = id
            self.refundId = refundId
            self.orderId = orderId
            self.deadlineDuration = deadlineDuration
            self.status = status
            self.cancelReason = cancelReason
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.appId = appId
            self.locationId = locationId
        }
    }
}

extension Square.TerminalRefund.CancelReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYER_CANCELED": .buyerCanceled
            case "SELLER_CANCELED": .sellerCanceled
            case "TIMED_OUT": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyerCanceled: "BUYER_CANCELED"
        case .sellerCanceled: "SELLER_CANCELED"
        case .timedOut: "TIMED_OUT"
        case .other(let value): value
        }
    }
}

extension Square.TerminalRefund {
    public enum CancelReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerCanceled
        case sellerCanceled
        case timedOut
        case other(String)
    }
}

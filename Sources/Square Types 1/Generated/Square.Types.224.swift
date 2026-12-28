public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentReminder: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var relativeScheduledDays: Int64?
        public var message: String?
        public var status: Square.InvoicePaymentReminder.Status?
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            uid: String? = nil,
            relativeScheduledDays: Int64? = nil,
            message: String? = nil,
            status: Square.InvoicePaymentReminder.Status? = nil,
            sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.uid = uid
            self.relativeScheduledDays = relativeScheduledDays
            self.message = message
            self.status = status
            self.sentAt = sentAt
        }
    }
}

extension Square.InvoicePaymentReminder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "NOT_APPLICABLE": .notApplicable
            case "SENT": .sent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .notApplicable: "NOT_APPLICABLE"
        case .sent: "SENT"
        case .other(let value): value
        }
    }
}

extension Square.InvoicePaymentReminder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case notApplicable
        case sent
        case other(String)
    }
}

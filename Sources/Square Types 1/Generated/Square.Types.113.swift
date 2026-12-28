public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispute: Hashable, Sendable, JSON.Coded {
        public var disputeId: String?
        public var id: String?
        public var amountMoney: Square.Money?
        public var reason: Square.Dispute.Reason?
        public var state: Square.Dispute.State?
        public var dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disputedPayment: Square.DisputedPayment?
        public var evidenceIds: [String]?
        public var cardBrand: Square.Dispute.CardBrand?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var brandDisputeId: String?
        public var reportedDate: String?
        public var reportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?
        public var locationId: String?

        public init(
            disputeId: String? = nil,
            id: String? = nil,
            amountMoney: Square.Money? = nil,
            reason: Square.Dispute.Reason? = nil,
            state: Square.Dispute.State? = nil,
            dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disputedPayment: Square.DisputedPayment? = nil,
            evidenceIds: [String]? = nil,
            cardBrand: Square.Dispute.CardBrand? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            brandDisputeId: String? = nil,
            reportedDate: String? = nil,
            reportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil,
            locationId: String? = nil
        ) {
            self.disputeId = disputeId
            self.id = id
            self.amountMoney = amountMoney
            self.reason = reason
            self.state = state
            self.dueAt = dueAt
            self.disputedPayment = disputedPayment
            self.evidenceIds = evidenceIds
            self.cardBrand = cardBrand
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.brandDisputeId = brandDisputeId
            self.reportedDate = reportedDate
            self.reportedAt = reportedAt
            self.version = version
            self.locationId = locationId
        }
    }
}

extension Square.Dispute.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMOUNT_DIFFERS": .amountDiffers
            case "CANCELLED": .cancelled
            case "DUPLICATE": .duplicate
            case "NO_KNOWLEDGE": .noKnowledge
            case "NOT_AS_DESCRIBED": .notAsDescribed
            case "NOT_RECEIVED": .notReceived
            case "PAID_BY_OTHER_MEANS": .paidByOtherMeans
            case "CUSTOMER_REQUESTS_CREDIT": .customerRequestsCredit
            case "EMV_LIABILITY_SHIFT": .emvLiabilityShift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amountDiffers: "AMOUNT_DIFFERS"
        case .cancelled: "CANCELLED"
        case .duplicate: "DUPLICATE"
        case .noKnowledge: "NO_KNOWLEDGE"
        case .notAsDescribed: "NOT_AS_DESCRIBED"
        case .notReceived: "NOT_RECEIVED"
        case .paidByOtherMeans: "PAID_BY_OTHER_MEANS"
        case .customerRequestsCredit: "CUSTOMER_REQUESTS_CREDIT"
        case .emvLiabilityShift: "EMV_LIABILITY_SHIFT"
        case .other(let value): value
        }
    }
}

extension Square.Dispute.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INQUIRY_EVIDENCE_REQUIRED": .inquiryEvidenceRequired
            case "INQUIRY_PROCESSING": .inquiryProcessing
            case "INQUIRY_CLOSED": .inquiryClosed
            case "EVIDENCE_REQUIRED": .evidenceRequired
            case "PROCESSING": .processing
            case "WON": .won
            case "LOST": .lost
            case "ACCEPTED": .accepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiryEvidenceRequired: "INQUIRY_EVIDENCE_REQUIRED"
        case .inquiryProcessing: "INQUIRY_PROCESSING"
        case .inquiryClosed: "INQUIRY_CLOSED"
        case .evidenceRequired: "EVIDENCE_REQUIRED"
        case .processing: "PROCESSING"
        case .won: "WON"
        case .lost: "LOST"
        case .accepted: "ACCEPTED"
        case .other(let value): value
        }
    }
}

extension Square.Dispute.CardBrand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER_BRAND": .otherBrand
            case "VISA": .visa
            case "MASTERCARD": .mastercard
            case "AMERICAN_EXPRESS": .americanExpress
            case "DISCOVER": .discover
            case "DISCOVER_DINERS": .discoverDiners
            case "JCB": .jcb
            case "CHINA_UNIONPAY": .chinaUnionpay
            case "SQUARE_GIFT_CARD": .squareGiftCard
            case "SQUARE_CAPITAL_CARD": .squareCapitalCard
            case "INTERAC": .interac
            case "EFTPOS": .eftpos
            case "FELICA": .felica
            case "EBT": .ebt
            case "QUICPAY": .quicpay
            case "ID": .id
            case "TRANSPORTATION_IC": .transportationIc
            case "CARNET": .carnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otherBrand: "OTHER_BRAND"
        case .visa: "VISA"
        case .mastercard: "MASTERCARD"
        case .americanExpress: "AMERICAN_EXPRESS"
        case .discover: "DISCOVER"
        case .discoverDiners: "DISCOVER_DINERS"
        case .jcb: "JCB"
        case .chinaUnionpay: "CHINA_UNIONPAY"
        case .squareGiftCard: "SQUARE_GIFT_CARD"
        case .squareCapitalCard: "SQUARE_CAPITAL_CARD"
        case .interac: "INTERAC"
        case .eftpos: "EFTPOS"
        case .felica: "FELICA"
        case .ebt: "EBT"
        case .quicpay: "QUICPAY"
        case .id: "ID"
        case .transportationIc: "TRANSPORTATION_IC"
        case .carnet: "CARNET"
        case .other(let value): value
        }
    }
}

extension Square.Dispute {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amountDiffers
        case cancelled
        case duplicate
        case noKnowledge
        case notAsDescribed
        case notReceived
        case paidByOtherMeans
        case customerRequestsCredit
        case emvLiabilityShift
        case other(String)
    }
}

extension Square.Dispute {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiryEvidenceRequired
        case inquiryProcessing
        case inquiryClosed
        case evidenceRequired
        case processing
        case won
        case lost
        case accepted
        case other(String)
    }
}

extension Square.Dispute {
    public enum CardBrand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherBrand
        case visa
        case mastercard
        case americanExpress
        case discover
        case discoverDiners
        case jcb
        case chinaUnionpay
        case squareGiftCard
        case squareCapitalCard
        case interac
        case eftpos
        case felica
        case ebt
        case quicpay
        case id
        case transportationIc
        case carnet
        case other(String)
    }
}

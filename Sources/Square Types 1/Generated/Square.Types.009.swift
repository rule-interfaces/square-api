public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var cardBrand: Square.Card.CardBrand?
        @Named("last_4")
        public var last4: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var cardholderName: String?
        public var billingAddress: Square.Address?
        public var fingerprint: String?
        public var customerId: String?
        public var merchantId: String?
        public var referenceId: String?
        public var enabled: Bool?
        public var cardType: Square.Card.CardType?
        public var prepaidType: Square.Card.PrepaidType?
        public var bin: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?
        public var cardCoBrand: Square.Card.CardCoBrand?
        public var issuerAlert: String?
        public var issuerAlertAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hsaFsa: Bool?

        @inline(never)
        public init(
            id: String? = nil,
            cardBrand: Square.Card.CardBrand? = nil,
            last4: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            cardholderName: String? = nil,
            billingAddress: Square.Address? = nil,
            fingerprint: String? = nil,
            customerId: String? = nil,
            merchantId: String? = nil,
            referenceId: String? = nil,
            enabled: Bool? = nil,
            cardType: Square.Card.CardType? = nil,
            prepaidType: Square.Card.PrepaidType? = nil,
            bin: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil,
            cardCoBrand: Square.Card.CardCoBrand? = nil,
            issuerAlert: String? = nil,
            issuerAlertAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hsaFsa: Bool? = nil
        ) {
            self.id = id
            self.cardBrand = cardBrand
            self.last4 = last4
            self.expMonth = expMonth
            self.expYear = expYear
            self.cardholderName = cardholderName
            self.billingAddress = billingAddress
            self.fingerprint = fingerprint
            self.customerId = customerId
            self.merchantId = merchantId
            self.referenceId = referenceId
            self.enabled = enabled
            self.cardType = cardType
            self.prepaidType = prepaidType
            self.bin = bin
            self.createdAt = createdAt
            self.disabledAt = disabledAt
            self.version = version
            self.cardCoBrand = cardCoBrand
            self.issuerAlert = issuerAlert
            self.issuerAlertAt = issuerAlertAt
            self.hsaFsa = hsaFsa
        }
    }
}

extension Square.Card.CardBrand {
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

extension Square.Card.CardType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN_CARD_TYPE": .unknownCardType
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownCardType: "UNKNOWN_CARD_TYPE"
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Square.Card.PrepaidType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN_PREPAID_TYPE": .unknownPrepaidType
            case "NOT_PREPAID": .notPrepaid
            case "PREPAID": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownPrepaidType: "UNKNOWN_PREPAID_TYPE"
        case .notPrepaid: "NOT_PREPAID"
        case .prepaid: "PREPAID"
        case .other(let value): value
        }
    }
}

extension Square.Card.CardCoBrand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "AFTERPAY": .afterpay
            case "CLEARPAY": .clearpay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .afterpay: "AFTERPAY"
        case .clearpay: "CLEARPAY"
        case .other(let value): value
        }
    }
}

extension Square.Card {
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

extension Square.Card {
    public enum CardType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownCardType
        case credit
        case debit
        case other(String)
    }
}

extension Square.Card {
    public enum PrepaidType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownPrepaidType
        case notPrepaid
        case prepaid
        case other(String)
    }
}

extension Square.Card {
    public enum CardCoBrand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case afterpay
        case clearpay
        case other(String)
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentRequest: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var requestMethod: Square.InvoicePaymentRequest.RequestMethod?
        public var requestType: Square.InvoicePaymentRequest.RequestType?
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var fixedAmountRequestedMoney: Square.Money?
        public var percentageRequested: String?
        public var tippingEnabled: Bool?
        public var automaticPaymentSource: Square.InvoicePaymentRequest.AutomaticPaymentSource?
        public var cardId: String?
        public var reminders: [Square.InvoicePaymentReminder]?
        public var computedAmountMoney: Square.Money?
        public var totalCompletedAmountMoney: Square.Money?
        public var roundingAdjustmentIncludedMoney: Square.Money?

        public init(
            uid: String? = nil,
            requestMethod: Square.InvoicePaymentRequest.RequestMethod? = nil,
            requestType: Square.InvoicePaymentRequest.RequestType? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            fixedAmountRequestedMoney: Square.Money? = nil,
            percentageRequested: String? = nil,
            tippingEnabled: Bool? = nil,
            automaticPaymentSource: Square.InvoicePaymentRequest.AutomaticPaymentSource? = nil,
            cardId: String? = nil,
            reminders: [Square.InvoicePaymentReminder]? = nil,
            computedAmountMoney: Square.Money? = nil,
            totalCompletedAmountMoney: Square.Money? = nil,
            roundingAdjustmentIncludedMoney: Square.Money? = nil
        ) {
            self.uid = uid
            self.requestMethod = requestMethod
            self.requestType = requestType
            self.dueDate = dueDate
            self.fixedAmountRequestedMoney = fixedAmountRequestedMoney
            self.percentageRequested = percentageRequested
            self.tippingEnabled = tippingEnabled
            self.automaticPaymentSource = automaticPaymentSource
            self.cardId = cardId
            self.reminders = reminders
            self.computedAmountMoney = computedAmountMoney
            self.totalCompletedAmountMoney = totalCompletedAmountMoney
            self.roundingAdjustmentIncludedMoney = roundingAdjustmentIncludedMoney
        }
    }
}

extension Square.InvoicePaymentRequest.RequestMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "CHARGE_CARD_ON_FILE": .chargeCardOnFile
            case "SHARE_MANUALLY": .shareManually
            case "CHARGE_BANK_ON_FILE": .chargeBankOnFile
            case "SMS": .sms
            case "SMS_CHARGE_CARD_ON_FILE": .smsChargeCardOnFile
            case "SMS_CHARGE_BANK_ON_FILE": .smsChargeBankOnFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .chargeCardOnFile: "CHARGE_CARD_ON_FILE"
        case .shareManually: "SHARE_MANUALLY"
        case .chargeBankOnFile: "CHARGE_BANK_ON_FILE"
        case .sms: "SMS"
        case .smsChargeCardOnFile: "SMS_CHARGE_CARD_ON_FILE"
        case .smsChargeBankOnFile: "SMS_CHARGE_BANK_ON_FILE"
        case .other(let value): value
        }
    }
}

extension Square.InvoicePaymentRequest.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BALANCE": .balance
            case "DEPOSIT": .deposit
            case "INSTALLMENT": .installment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balance: "BALANCE"
        case .deposit: "DEPOSIT"
        case .installment: "INSTALLMENT"
        case .other(let value): value
        }
    }
}

extension Square.InvoicePaymentRequest.AutomaticPaymentSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "CARD_ON_FILE": .cardOnFile
            case "BANK_ON_FILE": .bankOnFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .cardOnFile: "CARD_ON_FILE"
        case .bankOnFile: "BANK_ON_FILE"
        case .other(let value): value
        }
    }
}

extension Square.InvoicePaymentRequest {
    public enum RequestMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case chargeCardOnFile
        case shareManually
        case chargeBankOnFile
        case sms
        case smsChargeCardOnFile
        case smsChargeBankOnFile
        case other(String)
    }
}

extension Square.InvoicePaymentRequest {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balance
        case deposit
        case installment
        case other(String)
    }
}

extension Square.InvoicePaymentRequest {
    public enum AutomaticPaymentSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case cardOnFile
        case bankOnFile
        case other(String)
    }
}

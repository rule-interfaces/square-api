public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalCheckout: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money
        public var deviceOptions: Square.DeviceCheckoutOptions
        public var id: String?
        public var referenceId: String?
        public var note: String?
        public var orderId: String?
        public var paymentOptions: Square.PaymentOptions?
        public var deadlineDuration: String?
        public var status: String?
        public var cancelReason: Square.TerminalCheckout.CancelReason?
        public var paymentIds: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appId: String?
        public var locationId: String?
        public var paymentType: Square.TerminalCheckout.PaymentType?
        public var teamMemberId: String?
        public var customerId: String?
        public var appFeeMoney: Square.Money?
        public var statementDescriptionIdentifier: String?
        public var tipMoney: Square.Money?

        public init(
            amountMoney: Square.Money,
            deviceOptions: Square.DeviceCheckoutOptions,
            id: String? = nil,
            referenceId: String? = nil,
            note: String? = nil,
            orderId: String? = nil,
            paymentOptions: Square.PaymentOptions? = nil,
            deadlineDuration: String? = nil,
            status: String? = nil,
            cancelReason: Square.TerminalCheckout.CancelReason? = nil,
            paymentIds: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appId: String? = nil,
            locationId: String? = nil,
            paymentType: Square.TerminalCheckout.PaymentType? = nil,
            teamMemberId: String? = nil,
            customerId: String? = nil,
            appFeeMoney: Square.Money? = nil,
            statementDescriptionIdentifier: String? = nil,
            tipMoney: Square.Money? = nil
        ) {
            self.amountMoney = amountMoney
            self.deviceOptions = deviceOptions
            self.id = id
            self.referenceId = referenceId
            self.note = note
            self.orderId = orderId
            self.paymentOptions = paymentOptions
            self.deadlineDuration = deadlineDuration
            self.status = status
            self.cancelReason = cancelReason
            self.paymentIds = paymentIds
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.appId = appId
            self.locationId = locationId
            self.paymentType = paymentType
            self.teamMemberId = teamMemberId
            self.customerId = customerId
            self.appFeeMoney = appFeeMoney
            self.statementDescriptionIdentifier = statementDescriptionIdentifier
            self.tipMoney = tipMoney
        }
    }
}

extension Square.TerminalCheckout.CancelReason {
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

extension Square.TerminalCheckout.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD_PRESENT": .cardPresent
            case "MANUAL_CARD_ENTRY": .manualCardEntry
            case "FELICA_ID": .felicaId
            case "FELICA_QUICPAY": .felicaQuicpay
            case "FELICA_TRANSPORTATION_GROUP": .felicaTransportationGroup
            case "FELICA_ALL": .felicaAll
            case "PAYPAY": .paypay
            case "QR_CODE": .qrCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardPresent: "CARD_PRESENT"
        case .manualCardEntry: "MANUAL_CARD_ENTRY"
        case .felicaId: "FELICA_ID"
        case .felicaQuicpay: "FELICA_QUICPAY"
        case .felicaTransportationGroup: "FELICA_TRANSPORTATION_GROUP"
        case .felicaAll: "FELICA_ALL"
        case .paypay: "PAYPAY"
        case .qrCode: "QR_CODE"
        case .other(let value): value
        }
    }
}

extension Square.TerminalCheckout {
    public enum CancelReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerCanceled
        case sellerCanceled
        case timedOut
        case other(String)
    }
}

extension Square.TerminalCheckout {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardPresent
        case manualCardEntry
        case felicaId
        case felicaQuicpay
        case felicaTransportationGroup
        case felicaAll
        case paypay
        case qrCode
        case other(String)
    }
}

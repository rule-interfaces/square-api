public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalAction: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var deviceId: String?
        public var deadlineDuration: String?
        public var status: String?
        public var cancelReason: Square.TerminalAction.CancelReason?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appId: String?
        public var locationId: String?
        public var type: Square.TerminalAction.TypeValue?
        public var qrCodeOptions: Square.QrCodeOptions?
        public var saveCardOptions: Square.SaveCardOptions?
        public var signatureOptions: Square.SignatureOptions?
        public var confirmationOptions: Square.ConfirmationOptions?
        public var receiptOptions: Square.ReceiptOptions?
        public var dataCollectionOptions: Square.DataCollectionOptions?
        public var selectOptions: Square.SelectOptions?
        public var deviceMetadata: Square.DeviceMetadata?
        public var awaitNextAction: Bool?
        public var awaitNextActionDuration: String?

        @inline(never)
        public init(
            id: String? = nil,
            deviceId: String? = nil,
            deadlineDuration: String? = nil,
            status: String? = nil,
            cancelReason: Square.TerminalAction.CancelReason? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appId: String? = nil,
            locationId: String? = nil,
            type: Square.TerminalAction.TypeValue? = nil,
            qrCodeOptions: Square.QrCodeOptions? = nil,
            saveCardOptions: Square.SaveCardOptions? = nil,
            signatureOptions: Square.SignatureOptions? = nil,
            confirmationOptions: Square.ConfirmationOptions? = nil,
            receiptOptions: Square.ReceiptOptions? = nil,
            dataCollectionOptions: Square.DataCollectionOptions? = nil,
            selectOptions: Square.SelectOptions? = nil,
            deviceMetadata: Square.DeviceMetadata? = nil,
            awaitNextAction: Bool? = nil,
            awaitNextActionDuration: String? = nil
        ) {
            self.id = id
            self.deviceId = deviceId
            self.deadlineDuration = deadlineDuration
            self.status = status
            self.cancelReason = cancelReason
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.appId = appId
            self.locationId = locationId
            self.type = type
            self.qrCodeOptions = qrCodeOptions
            self.saveCardOptions = saveCardOptions
            self.signatureOptions = signatureOptions
            self.confirmationOptions = confirmationOptions
            self.receiptOptions = receiptOptions
            self.dataCollectionOptions = dataCollectionOptions
            self.selectOptions = selectOptions
            self.deviceMetadata = deviceMetadata
            self.awaitNextAction = awaitNextAction
            self.awaitNextActionDuration = awaitNextActionDuration
        }
    }
}

extension Square.TerminalAction.CancelReason {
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

extension Square.TerminalAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QR_CODE": .qrCode
            case "PING": .ping
            case "SAVE_CARD": .saveCard
            case "SIGNATURE": .signature
            case "CONFIRMATION": .confirmation
            case "RECEIPT": .receipt
            case "DATA_COLLECTION": .dataCollection
            case "SELECT": .select
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qrCode: "QR_CODE"
        case .ping: "PING"
        case .saveCard: "SAVE_CARD"
        case .signature: "SIGNATURE"
        case .confirmation: "CONFIRMATION"
        case .receipt: "RECEIPT"
        case .dataCollection: "DATA_COLLECTION"
        case .select: "SELECT"
        case .other(let value): value
        }
    }
}

extension Square.TerminalAction {
    public enum CancelReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerCanceled
        case sellerCanceled
        case timedOut
        case other(String)
    }
}

extension Square.TerminalAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qrCode
        case ping
        case saveCard
        case signature
        case confirmation
        case receipt
        case dataCollection
        case select
        case other(String)
    }
}

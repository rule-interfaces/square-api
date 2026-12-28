public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var version: Int64?
        public var locationId: String?
        public var orderId: String?
        public var primaryRecipient: Square.InvoiceRecipient?
        public var paymentRequests: [Square.InvoicePaymentRequest]?
        public var deliveryMethod: Square.Invoice.DeliveryMethod?
        public var invoiceNumber: String?
        public var title: String?
        public var description: String?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publicUrl: String?
        public var nextPaymentAmountMoney: Square.Money?
        public var status: Square.Invoice.Status?
        public var timezone: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var acceptedPaymentMethods: Square.InvoiceAcceptedPaymentMethods?
        public var customFields: [Square.InvoiceCustomField]?
        public var subscriptionId: String?
        public var saleOrServiceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var paymentConditions: String?
        public var storePaymentMethodEnabled: Bool?
        public var attachments: [Square.InvoiceAttachment]?
        public var creatorTeamMemberId: String?

        @inline(never)
        public init(
            id: String? = nil,
            version: Int64? = nil,
            locationId: String? = nil,
            orderId: String? = nil,
            primaryRecipient: Square.InvoiceRecipient? = nil,
            paymentRequests: [Square.InvoicePaymentRequest]? = nil,
            deliveryMethod: Square.Invoice.DeliveryMethod? = nil,
            invoiceNumber: String? = nil,
            title: String? = nil,
            description: String? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publicUrl: String? = nil,
            nextPaymentAmountMoney: Square.Money? = nil,
            status: Square.Invoice.Status? = nil,
            timezone: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptedPaymentMethods: Square.InvoiceAcceptedPaymentMethods? = nil,
            customFields: [Square.InvoiceCustomField]? = nil,
            subscriptionId: String? = nil,
            saleOrServiceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paymentConditions: String? = nil,
            storePaymentMethodEnabled: Bool? = nil,
            attachments: [Square.InvoiceAttachment]? = nil,
            creatorTeamMemberId: String? = nil
        ) {
            self.id = id
            self.version = version
            self.locationId = locationId
            self.orderId = orderId
            self.primaryRecipient = primaryRecipient
            self.paymentRequests = paymentRequests
            self.deliveryMethod = deliveryMethod
            self.invoiceNumber = invoiceNumber
            self.title = title
            self.description = description
            self.scheduledAt = scheduledAt
            self.publicUrl = publicUrl
            self.nextPaymentAmountMoney = nextPaymentAmountMoney
            self.status = status
            self.timezone = timezone
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedPaymentMethods = acceptedPaymentMethods
            self.customFields = customFields
            self.subscriptionId = subscriptionId
            self.saleOrServiceDate = saleOrServiceDate
            self.paymentConditions = paymentConditions
            self.storePaymentMethodEnabled = storePaymentMethodEnabled
            self.attachments = attachments
            self.creatorTeamMemberId = creatorTeamMemberId
        }
    }
}

extension Square.Invoice.DeliveryMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "SHARE_MANUALLY": .shareManually
            case "SMS": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .shareManually: "SHARE_MANUALLY"
        case .sms: "SMS"
        case .other(let value): value
        }
    }
}

extension Square.Invoice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "UNPAID": .unpaid
            case "SCHEDULED": .scheduled
            case "PARTIALLY_PAID": .partiallyPaid
            case "PAID": .paid
            case "PARTIALLY_REFUNDED": .partiallyRefunded
            case "REFUNDED": .refunded
            case "CANCELED": .canceled
            case "FAILED": .failed
            case "PAYMENT_PENDING": .paymentPending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .unpaid: "UNPAID"
        case .scheduled: "SCHEDULED"
        case .partiallyPaid: "PARTIALLY_PAID"
        case .paid: "PAID"
        case .partiallyRefunded: "PARTIALLY_REFUNDED"
        case .refunded: "REFUNDED"
        case .canceled: "CANCELED"
        case .failed: "FAILED"
        case .paymentPending: "PAYMENT_PENDING"
        case .other(let value): value
        }
    }
}

extension Square.Invoice {
    public enum DeliveryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case shareManually
        case sms
        case other(String)
    }
}

extension Square.Invoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case unpaid
        case scheduled
        case partiallyPaid
        case paid
        case partiallyRefunded
        case refunded
        case canceled
        case failed
        case paymentPending
        case other(String)
    }
}

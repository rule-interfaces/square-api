public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var locationId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenders: [Square.Tender]?
        public var refunds: [Square.Refund]?
        public var referenceId: String?
        public var product: Square.Transaction.Product?
        public var clientId: String?
        public var shippingAddress: Square.Address?
        public var orderId: String?

        public init(
            id: String? = nil,
            locationId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenders: [Square.Tender]? = nil,
            refunds: [Square.Refund]? = nil,
            referenceId: String? = nil,
            product: Square.Transaction.Product? = nil,
            clientId: String? = nil,
            shippingAddress: Square.Address? = nil,
            orderId: String? = nil
        ) {
            self.id = id
            self.locationId = locationId
            self.createdAt = createdAt
            self.tenders = tenders
            self.refunds = refunds
            self.referenceId = referenceId
            self.product = product
            self.clientId = clientId
            self.shippingAddress = shippingAddress
            self.orderId = orderId
        }
    }
}

extension Square.Transaction.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGISTER": .register
            case "EXTERNAL_API": .externalApi
            case "BILLING": .billing
            case "APPOINTMENTS": .appointments
            case "INVOICES": .invoices
            case "ONLINE_STORE": .onlineStore
            case "PAYROLL": .payroll
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .register: "REGISTER"
        case .externalApi: "EXTERNAL_API"
        case .billing: "BILLING"
        case .appointments: "APPOINTMENTS"
        case .invoices: "INVOICES"
        case .onlineStore: "ONLINE_STORE"
        case .payroll: "PAYROLL"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Square.Transaction {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case register
        case externalApi
        case billing
        case appointments
        case invoices
        case onlineStore
        case payroll
        case other
        case otherValue(String)
    }
}

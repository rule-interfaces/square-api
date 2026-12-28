public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Order: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var id: String?
        public var buyerEmail: String?
        public var recipientName: String?
        public var recipientPhoneNumber: String?
        public var state: Square.V1Order.State?
        public var shippingAddress: Square.Address?
        public var subtotalMoney: Square.V1Money?
        public var totalShippingMoney: Square.V1Money?
        public var totalTaxMoney: Square.V1Money?
        public var totalPriceMoney: Square.V1Money?
        public var totalDiscountMoney: Square.V1Money?
        public var createdAt: String?
        public var updatedAt: String?
        public var expiresAt: String?
        public var paymentId: String?
        public var buyerNote: String?
        public var completedNote: String?
        public var refundedNote: String?
        public var canceledNote: String?
        public var tender: Square.V1Tender?
        public var orderHistory: [Square.V1OrderHistoryEntry]?
        public var promoCode: String?
        public var btcReceiveAddress: String?
        public var btcPriceSatoshi: Double?

        @inline(never)
        public init(
            errors: [Square.Error]? = nil,
            id: String? = nil,
            buyerEmail: String? = nil,
            recipientName: String? = nil,
            recipientPhoneNumber: String? = nil,
            state: Square.V1Order.State? = nil,
            shippingAddress: Square.Address? = nil,
            subtotalMoney: Square.V1Money? = nil,
            totalShippingMoney: Square.V1Money? = nil,
            totalTaxMoney: Square.V1Money? = nil,
            totalPriceMoney: Square.V1Money? = nil,
            totalDiscountMoney: Square.V1Money? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            expiresAt: String? = nil,
            paymentId: String? = nil,
            buyerNote: String? = nil,
            completedNote: String? = nil,
            refundedNote: String? = nil,
            canceledNote: String? = nil,
            tender: Square.V1Tender? = nil,
            orderHistory: [Square.V1OrderHistoryEntry]? = nil,
            promoCode: String? = nil,
            btcReceiveAddress: String? = nil,
            btcPriceSatoshi: Double? = nil
        ) {
            self.errors = errors
            self.id = id
            self.buyerEmail = buyerEmail
            self.recipientName = recipientName
            self.recipientPhoneNumber = recipientPhoneNumber
            self.state = state
            self.shippingAddress = shippingAddress
            self.subtotalMoney = subtotalMoney
            self.totalShippingMoney = totalShippingMoney
            self.totalTaxMoney = totalTaxMoney
            self.totalPriceMoney = totalPriceMoney
            self.totalDiscountMoney = totalDiscountMoney
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.paymentId = paymentId
            self.buyerNote = buyerNote
            self.completedNote = completedNote
            self.refundedNote = refundedNote
            self.canceledNote = canceledNote
            self.tender = tender
            self.orderHistory = orderHistory
            self.promoCode = promoCode
            self.btcReceiveAddress = btcReceiveAddress
            self.btcPriceSatoshi = btcPriceSatoshi
        }
    }
}

extension Square.V1Order.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "OPEN": .open
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "REFUNDED": .refunded
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .open: "OPEN"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .refunded: "REFUNDED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Square.V1Order {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case open
        case completed
        case canceled
        case refunded
        case rejected
        case other(String)
    }
}

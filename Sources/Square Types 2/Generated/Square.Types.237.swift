public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Tender: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Square.V1Tender.TypeValue?
        public var name: String?
        public var employeeId: String?
        public var receiptUrl: String?
        public var cardBrand: Square.V1Tender.CardBrand?
        public var panSuffix: String?
        public var entryMethod: Square.V1Tender.EntryMethod?
        public var paymentNote: String?
        public var totalMoney: Square.V1Money?
        public var tenderedMoney: Square.V1Money?
        public var tenderedAt: String?
        public var settledAt: String?
        public var changeBackMoney: Square.V1Money?
        public var refundedMoney: Square.V1Money?
        public var isExchange: Bool?

        public init(
            id: String? = nil,
            type: Square.V1Tender.TypeValue? = nil,
            name: String? = nil,
            employeeId: String? = nil,
            receiptUrl: String? = nil,
            cardBrand: Square.V1Tender.CardBrand? = nil,
            panSuffix: String? = nil,
            entryMethod: Square.V1Tender.EntryMethod? = nil,
            paymentNote: String? = nil,
            totalMoney: Square.V1Money? = nil,
            tenderedMoney: Square.V1Money? = nil,
            tenderedAt: String? = nil,
            settledAt: String? = nil,
            changeBackMoney: Square.V1Money? = nil,
            refundedMoney: Square.V1Money? = nil,
            isExchange: Bool? = nil
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.employeeId = employeeId
            self.receiptUrl = receiptUrl
            self.cardBrand = cardBrand
            self.panSuffix = panSuffix
            self.entryMethod = entryMethod
            self.paymentNote = paymentNote
            self.totalMoney = totalMoney
            self.tenderedMoney = tenderedMoney
            self.tenderedAt = tenderedAt
            self.settledAt = settledAt
            self.changeBackMoney = changeBackMoney
            self.refundedMoney = refundedMoney
            self.isExchange = isExchange
        }
    }
}

extension Square.V1Tender.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT_CARD": .creditCard
            case "CASH": .cash
            case "THIRD_PARTY_CARD": .thirdPartyCard
            case "NO_SALE": .noSale
            case "SQUARE_WALLET": .squareWallet
            case "SQUARE_GIFT_CARD": .squareGiftCard
            case "UNKNOWN": .unknown
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "CREDIT_CARD"
        case .cash: "CASH"
        case .thirdPartyCard: "THIRD_PARTY_CARD"
        case .noSale: "NO_SALE"
        case .squareWallet: "SQUARE_WALLET"
        case .squareGiftCard: "SQUARE_GIFT_CARD"
        case .unknown: "UNKNOWN"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Square.V1Tender.CardBrand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER_BRAND": .otherBrand
            case "VISA": .visa
            case "MASTER_CARD": .masterCard
            case "AMERICAN_EXPRESS": .americanExpress
            case "DISCOVER": .discover
            case "DISCOVER_DINERS": .discoverDiners
            case "JCB": .jcb
            case "CHINA_UNIONPAY": .chinaUnionpay
            case "SQUARE_GIFT_CARD": .squareGiftCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otherBrand: "OTHER_BRAND"
        case .visa: "VISA"
        case .masterCard: "MASTER_CARD"
        case .americanExpress: "AMERICAN_EXPRESS"
        case .discover: "DISCOVER"
        case .discoverDiners: "DISCOVER_DINERS"
        case .jcb: "JCB"
        case .chinaUnionpay: "CHINA_UNIONPAY"
        case .squareGiftCard: "SQUARE_GIFT_CARD"
        case .other(let value): value
        }
    }
}

extension Square.V1Tender.EntryMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "SCANNED": .scanned
            case "SQUARE_CASH": .squareCash
            case "SQUARE_WALLET": .squareWallet
            case "SWIPED": .swiped
            case "WEB_FORM": .webForm
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .scanned: "SCANNED"
        case .squareCash: "SQUARE_CASH"
        case .squareWallet: "SQUARE_WALLET"
        case .swiped: "SWIPED"
        case .webForm: "WEB_FORM"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Square.V1Tender {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case cash
        case thirdPartyCard
        case noSale
        case squareWallet
        case squareGiftCard
        case unknown
        case other
        case otherValue(String)
    }
}

extension Square.V1Tender {
    public enum CardBrand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherBrand
        case visa
        case masterCard
        case americanExpress
        case discover
        case discoverDiners
        case jcb
        case chinaUnionpay
        case squareGiftCard
        case other(String)
    }
}

extension Square.V1Tender {
    public enum EntryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case scanned
        case squareCash
        case squareWallet
        case swiped
        case webForm
        case other
        case otherValue(String)
    }
}

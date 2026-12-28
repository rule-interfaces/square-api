public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tender: Hashable, Sendable, JSON.Coded {
        public var type: Square.Tender.TypeValue
        public var id: String?
        public var locationId: String?
        public var transactionId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var note: String?
        public var amountMoney: Square.Money?
        public var tipMoney: Square.Money?
        public var processingFeeMoney: Square.Money?
        public var customerId: String?
        public var cardDetails: Square.TenderCardDetails?
        public var cashDetails: Square.TenderCashDetails?
        public var bankAccountDetails: Square.TenderBankAccountDetails?
        public var buyNowPayLaterDetails: Square.TenderBuyNowPayLaterDetails?
        public var squareAccountDetails: Square.TenderSquareAccountDetails?
        public var additionalRecipients: [Square.AdditionalRecipient]?
        public var paymentId: String?

        @inline(never)
        public init(
            type: Square.Tender.TypeValue,
            id: String? = nil,
            locationId: String? = nil,
            transactionId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            note: String? = nil,
            amountMoney: Square.Money? = nil,
            tipMoney: Square.Money? = nil,
            processingFeeMoney: Square.Money? = nil,
            customerId: String? = nil,
            cardDetails: Square.TenderCardDetails? = nil,
            cashDetails: Square.TenderCashDetails? = nil,
            bankAccountDetails: Square.TenderBankAccountDetails? = nil,
            buyNowPayLaterDetails: Square.TenderBuyNowPayLaterDetails? = nil,
            squareAccountDetails: Square.TenderSquareAccountDetails? = nil,
            additionalRecipients: [Square.AdditionalRecipient]? = nil,
            paymentId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.locationId = locationId
            self.transactionId = transactionId
            self.createdAt = createdAt
            self.note = note
            self.amountMoney = amountMoney
            self.tipMoney = tipMoney
            self.processingFeeMoney = processingFeeMoney
            self.customerId = customerId
            self.cardDetails = cardDetails
            self.cashDetails = cashDetails
            self.bankAccountDetails = bankAccountDetails
            self.buyNowPayLaterDetails = buyNowPayLaterDetails
            self.squareAccountDetails = squareAccountDetails
            self.additionalRecipients = additionalRecipients
            self.paymentId = paymentId
        }
    }
}

extension Square.Tender.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "CASH": .cash
            case "THIRD_PARTY_CARD": .thirdPartyCard
            case "SQUARE_GIFT_CARD": .squareGiftCard
            case "NO_SALE": .noSale
            case "BANK_ACCOUNT": .bankAccount
            case "WALLET": .wallet
            case "BUY_NOW_PAY_LATER": .buyNowPayLater
            case "SQUARE_ACCOUNT": .squareAccount
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .cash: "CASH"
        case .thirdPartyCard: "THIRD_PARTY_CARD"
        case .squareGiftCard: "SQUARE_GIFT_CARD"
        case .noSale: "NO_SALE"
        case .bankAccount: "BANK_ACCOUNT"
        case .wallet: "WALLET"
        case .buyNowPayLater: "BUY_NOW_PAY_LATER"
        case .squareAccount: "SQUARE_ACCOUNT"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Square.Tender {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case cash
        case thirdPartyCard
        case squareGiftCard
        case noSale
        case bankAccount
        case wallet
        case buyNowPayLater
        case squareAccount
        case other
        case otherValue(String)
    }
}

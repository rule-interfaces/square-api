public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenderBuyNowPayLaterDetails: Hashable, Sendable, JSON.Coded {
        public var buyNowPayLaterBrand: Square.TenderBuyNowPayLaterDetails.BuyNowPayLaterBrand?
        public var status: Square.TenderBuyNowPayLaterDetails.Status?

        public init(buyNowPayLaterBrand: Square.TenderBuyNowPayLaterDetails.BuyNowPayLaterBrand? = nil, status: Square.TenderBuyNowPayLaterDetails.Status? = nil) {
            self.buyNowPayLaterBrand = buyNowPayLaterBrand
            self.status = status
        }
    }
}

extension Square.TenderBuyNowPayLaterDetails.BuyNowPayLaterBrand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER_BRAND": .otherBrand
            case "AFTERPAY": .afterpay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otherBrand: "OTHER_BRAND"
        case .afterpay: "AFTERPAY"
        case .other(let value): value
        }
    }
}

extension Square.TenderBuyNowPayLaterDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZED": .authorized
            case "CAPTURED": .captured
            case "VOIDED": .voided
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorized: "AUTHORIZED"
        case .captured: "CAPTURED"
        case .voided: "VOIDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Square.TenderBuyNowPayLaterDetails {
    public enum BuyNowPayLaterBrand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otherBrand
        case afterpay
        case other(String)
    }
}

extension Square.TenderBuyNowPayLaterDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorized
        case captured
        case voided
        case failed
        case other(String)
    }
}

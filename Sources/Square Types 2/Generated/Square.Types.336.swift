public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutFee: Hashable, Sendable, JSON.Coded {
        public var amountMoney: Square.Money?
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Square.PayoutFee.TypeValue?

        public init(amountMoney: Square.Money? = nil, effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: Square.PayoutFee.TypeValue? = nil) {
            self.amountMoney = amountMoney
            self.effectiveAt = effectiveAt
            self.type = type
        }
    }
}

extension Square.PayoutFee.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRANSFER_FEE": .transferFee
            case "TAX_ON_TRANSFER_FEE": .taxOnTransferFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transferFee: "TRANSFER_FEE"
        case .taxOnTransferFee: "TAX_ON_TRANSFER_FEE"
        case .other(let value): value
        }
    }
}

extension Square.PayoutFee {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transferFee
        case taxOnTransferFee
        case other(String)
    }
}

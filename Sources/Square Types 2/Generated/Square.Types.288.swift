public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingFee: Hashable, Sendable, JSON.Coded {
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?
        public var amountMoney: Square.Money?

        public init(effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: String? = nil, amountMoney: Square.Money? = nil) {
            self.effectiveAt = effectiveAt
            self.type = type
            self.amountMoney = amountMoney
        }
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityBlock: Hashable, Sendable, JSON.Coded {
        public let reason: Square.GiftCardActivityBlock.Reason

        public init() {
            self.reason = .chargebackBlock
        }

        private init(reason: Square.GiftCardActivityBlock.Reason) {
            self.reason = reason
        }
    }
}

extension Square.GiftCardActivityBlock.Reason {
    public var description: String { rawValue }
}

extension Square.GiftCardActivityBlock {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chargebackBlock = "CHARGEBACK_BLOCK"
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCardActivityUnblock: Hashable, Sendable, JSON.Coded {
        public let reason: Square.GiftCardActivityUnblock.Reason

        public init() {
            self.reason = .chargebackUnblock
        }

        private init(reason: Square.GiftCardActivityUnblock.Reason) {
            self.reason = reason
        }
    }
}

extension Square.GiftCardActivityUnblock.Reason {
    public var description: String { rawValue }
}

extension Square.GiftCardActivityUnblock {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chargebackUnblock = "CHARGEBACK_UNBLOCK"
    }
}

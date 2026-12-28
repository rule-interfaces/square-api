public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentOptions: Hashable, Sendable, JSON.Coded {
        public var autocomplete: Bool?
        public var delayDuration: String?
        public var acceptPartialAuthorization: Bool?
        public var delayAction: Square.PaymentOptions.DelayAction?

        public init(autocomplete: Bool? = nil, delayDuration: String? = nil, acceptPartialAuthorization: Bool? = nil, delayAction: Square.PaymentOptions.DelayAction? = nil) {
            self.autocomplete = autocomplete
            self.delayDuration = delayDuration
            self.acceptPartialAuthorization = acceptPartialAuthorization
            self.delayAction = delayAction
        }
    }
}

extension Square.PaymentOptions.DelayAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCEL": .cancel
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "CANCEL"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension Square.PaymentOptions {
    public enum DelayAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case complete
        case other(String)
    }
}

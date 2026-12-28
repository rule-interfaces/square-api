public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var type: Square.Destination.TypeValue?
        public var id: String?

        public init(type: Square.Destination.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Square.Destination.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_ACCOUNT": .bankAccount
            case "CARD": .card
            case "SQUARE_BALANCE": .squareBalance
            case "SQUARE_STORED_BALANCE": .squareStoredBalance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "BANK_ACCOUNT"
        case .card: "CARD"
        case .squareBalance: "SQUARE_BALANCE"
        case .squareStoredBalance: "SQUARE_STORED_BALANCE"
        case .other(let value): value
        }
    }
}

extension Square.Destination {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case squareBalance
        case squareStoredBalance
        case other(String)
    }
}

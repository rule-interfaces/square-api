public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftCard: Hashable, Sendable, JSON.Coded {
        public var type: Square.GiftCard.TypeValue
        public var id: String?
        public var ganSource: Square.GiftCard.GanSource?
        public var state: Square.GiftCard.State?
        public var balanceMoney: Square.Money?
        public var gan: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerIds: [String]?

        public init(
            type: Square.GiftCard.TypeValue,
            id: String? = nil,
            ganSource: Square.GiftCard.GanSource? = nil,
            state: Square.GiftCard.State? = nil,
            balanceMoney: Square.Money? = nil,
            gan: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerIds: [String]? = nil
        ) {
            self.type = type
            self.id = id
            self.ganSource = ganSource
            self.state = state
            self.balanceMoney = balanceMoney
            self.gan = gan
            self.createdAt = createdAt
            self.customerIds = customerIds
        }
    }
}

extension Square.GiftCard.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHYSICAL": .physical
            case "DIGITAL": .digital
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physical: "PHYSICAL"
        case .digital: "DIGITAL"
        case .other(let value): value
        }
    }
}

extension Square.GiftCard.GanSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SQUARE": .square
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .square: "SQUARE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Square.GiftCard.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            case "BLOCKED": .blocked
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .blocked: "BLOCKED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension Square.GiftCard {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physical
        case digital
        case other(String)
    }
}

extension Square.GiftCard {
    public enum GanSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case square
        case other
        case otherValue(String)
    }
}

extension Square.GiftCard {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case blocked
        case pending
        case other(String)
    }
}

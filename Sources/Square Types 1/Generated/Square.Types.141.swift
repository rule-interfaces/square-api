public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceCustomField: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: String?
        public var placement: Square.InvoiceCustomField.Placement?

        public init(label: String? = nil, value: String? = nil, placement: Square.InvoiceCustomField.Placement? = nil) {
            self.label = label
            self.value = value
            self.placement = placement
        }
    }
}

extension Square.InvoiceCustomField.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABOVE_LINE_ITEMS": .aboveLineItems
            case "BELOW_LINE_ITEMS": .belowLineItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aboveLineItems: "ABOVE_LINE_ITEMS"
        case .belowLineItems: "BELOW_LINE_ITEMS"
        case .other(let value): value
        }
    }
}

extension Square.InvoiceCustomField {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aboveLineItems
        case belowLineItems
        case other(String)
    }
}

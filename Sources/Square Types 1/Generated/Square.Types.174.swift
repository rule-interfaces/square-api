public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationDetails: Hashable, Sendable, JSON.Coded {
        public var squareProduct: Square.ApplicationDetails.SquareProduct?
        public var applicationId: String?

        public init(squareProduct: Square.ApplicationDetails.SquareProduct? = nil, applicationId: String? = nil) {
            self.squareProduct = squareProduct
            self.applicationId = applicationId
        }
    }
}

extension Square.ApplicationDetails.SquareProduct {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPOINTMENTS": .appointments
            case "ECOMMERCE_API": .ecommerceApi
            case "INVOICES": .invoices
            case "ONLINE_STORE": .onlineStore
            case "OTHER": .other
            case "RESTAURANTS": .restaurants
            case "RETAIL": .retail
            case "SQUARE_POS": .squarePos
            case "TERMINAL_API": .terminalApi
            case "VIRTUAL_TERMINAL": .virtualTerminal
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appointments: "APPOINTMENTS"
        case .ecommerceApi: "ECOMMERCE_API"
        case .invoices: "INVOICES"
        case .onlineStore: "ONLINE_STORE"
        case .other: "OTHER"
        case .restaurants: "RESTAURANTS"
        case .retail: "RETAIL"
        case .squarePos: "SQUARE_POS"
        case .terminalApi: "TERMINAL_API"
        case .virtualTerminal: "VIRTUAL_TERMINAL"
        case .otherValue(let value): value
        }
    }
}

extension Square.ApplicationDetails {
    public enum SquareProduct: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appointments
        case ecommerceApi
        case invoices
        case onlineStore
        case other
        case restaurants
        case retail
        case squarePos
        case terminalApi
        case virtualTerminal
        case otherValue(String)
    }
}

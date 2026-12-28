public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceApplication: Hashable, Sendable, JSON.Coded {
        public var product: Square.SourceApplication.Product?
        public var applicationId: String?
        public var name: String?

        public init(product: Square.SourceApplication.Product? = nil, applicationId: String? = nil, name: String? = nil) {
            self.product = product
            self.applicationId = applicationId
            self.name = name
        }
    }
}

extension Square.SourceApplication.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SQUARE_POS": .squarePos
            case "EXTERNAL_API": .externalApi
            case "BILLING": .billing
            case "APPOINTMENTS": .appointments
            case "INVOICES": .invoices
            case "ONLINE_STORE": .onlineStore
            case "PAYROLL": .payroll
            case "DASHBOARD": .dashboard
            case "ITEM_LIBRARY_IMPORT": .itemLibraryImport
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .squarePos: "SQUARE_POS"
        case .externalApi: "EXTERNAL_API"
        case .billing: "BILLING"
        case .appointments: "APPOINTMENTS"
        case .invoices: "INVOICES"
        case .onlineStore: "ONLINE_STORE"
        case .payroll: "PAYROLL"
        case .dashboard: "DASHBOARD"
        case .itemLibraryImport: "ITEM_LIBRARY_IMPORT"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Square.SourceApplication {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case squarePos
        case externalApi
        case billing
        case appointments
        case invoices
        case onlineStore
        case payroll
        case dashboard
        case itemLibraryImport
        case other
        case otherValue(String)
    }
}

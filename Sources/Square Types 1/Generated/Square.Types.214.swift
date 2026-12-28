public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerCreationSourceFilter: Hashable, Sendable, JSON.Coded {
        public var values: [Square.CustomerCreationSourceFilter.Values]?
        public var rule: Square.CustomerCreationSourceFilter.Rule?

        public init(values: [Square.CustomerCreationSourceFilter.Values]? = nil, rule: Square.CustomerCreationSourceFilter.Rule? = nil) {
            self.values = values
            self.rule = rule
        }
    }
}

extension Square.CustomerCreationSourceFilter.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER": .other
            case "APPOINTMENTS": .appointments
            case "COUPON": .coupon
            case "DELETION_RECOVERY": .deletionRecovery
            case "DIRECTORY": .directory
            case "EGIFTING": .egifting
            case "EMAIL_COLLECTION": .emailCollection
            case "FEEDBACK": .feedback
            case "IMPORT": .`import`
            case "INVOICES": .invoices
            case "LOYALTY": .loyalty
            case "MARKETING": .marketing
            case "MERGE": .merge
            case "ONLINE_STORE": .onlineStore
            case "INSTANT_PROFILE": .instantProfile
            case "TERMINAL": .terminal
            case "THIRD_PARTY": .thirdParty
            case "THIRD_PARTY_IMPORT": .thirdPartyImport
            case "UNMERGE_RECOVERY": .unmergeRecovery
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "OTHER"
        case .appointments: "APPOINTMENTS"
        case .coupon: "COUPON"
        case .deletionRecovery: "DELETION_RECOVERY"
        case .directory: "DIRECTORY"
        case .egifting: "EGIFTING"
        case .emailCollection: "EMAIL_COLLECTION"
        case .feedback: "FEEDBACK"
        case .`import`: "IMPORT"
        case .invoices: "INVOICES"
        case .loyalty: "LOYALTY"
        case .marketing: "MARKETING"
        case .merge: "MERGE"
        case .onlineStore: "ONLINE_STORE"
        case .instantProfile: "INSTANT_PROFILE"
        case .terminal: "TERMINAL"
        case .thirdParty: "THIRD_PARTY"
        case .thirdPartyImport: "THIRD_PARTY_IMPORT"
        case .unmergeRecovery: "UNMERGE_RECOVERY"
        case .otherValue(let value): value
        }
    }
}

extension Square.CustomerCreationSourceFilter.Rule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDE": .include
            case "EXCLUDE": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "INCLUDE"
        case .exclude: "EXCLUDE"
        case .other(let value): value
        }
    }
}

extension Square.CustomerCreationSourceFilter {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case appointments
        case coupon
        case deletionRecovery
        case directory
        case egifting
        case emailCollection
        case feedback
        case `import`
        case invoices
        case loyalty
        case marketing
        case merge
        case onlineStore
        case instantProfile
        case terminal
        case thirdParty
        case thirdPartyImport
        case unmergeRecovery
        case otherValue(String)
    }
}

extension Square.CustomerCreationSourceFilter {
    public enum Rule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

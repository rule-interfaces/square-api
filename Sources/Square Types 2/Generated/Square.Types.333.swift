public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenderCardDetails: Hashable, Sendable, JSON.Coded {
        public var status: Square.TenderCardDetails.Status?
        public var card: Square.Card?
        public var entryMethod: Square.TenderCardDetails.EntryMethod?

        @inline(never)
        public init(status: Square.TenderCardDetails.Status? = nil, card: Square.Card? = nil, entryMethod: Square.TenderCardDetails.EntryMethod? = nil) {
            self.status = status
            self.card = card
            self.entryMethod = entryMethod
        }
    }
}

extension Square.TenderCardDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORIZED": .authorized
            case "CAPTURED": .captured
            case "VOIDED": .voided
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorized: "AUTHORIZED"
        case .captured: "CAPTURED"
        case .voided: "VOIDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Square.TenderCardDetails.EntryMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SWIPED": .swiped
            case "KEYED": .keyed
            case "EMV": .emv
            case "ON_FILE": .onFile
            case "CONTACTLESS": .contactless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .swiped: "SWIPED"
        case .keyed: "KEYED"
        case .emv: "EMV"
        case .onFile: "ON_FILE"
        case .contactless: "CONTACTLESS"
        case .other(let value): value
        }
    }
}

extension Square.TenderCardDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorized
        case captured
        case voided
        case failed
        case other(String)
    }
}

extension Square.TenderCardDetails {
    public enum EntryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case swiped
        case keyed
        case emv
        case onFile
        case contactless
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenderSquareAccountDetails: Hashable, Sendable, JSON.Coded {
        public var status: Square.TenderSquareAccountDetails.Status?

        public init(status: Square.TenderSquareAccountDetails.Status? = nil) {
            self.status = status
        }
    }
}

extension Square.TenderSquareAccountDetails.Status {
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

extension Square.TenderSquareAccountDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorized
        case captured
        case voided
        case failed
        case other(String)
    }
}

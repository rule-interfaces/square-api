public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenderBankAccountDetails: Hashable, Sendable, JSON.Coded {
        public var status: Square.TenderBankAccountDetails.Status?

        public init(status: Square.TenderBankAccountDetails.Status? = nil) {
            self.status = status
        }
    }
}

extension Square.TenderBankAccountDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Square.TenderBankAccountDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case other(String)
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterDomainResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var status: Square.RegisterDomainResponse.Status?

        public init(errors: [Square.Error]? = nil, status: Square.RegisterDomainResponse.Status? = nil) {
            self.errors = errors
            self.status = status
        }
    }
}

extension Square.RegisterDomainResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension Square.RegisterDomainResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case other(String)
    }
}

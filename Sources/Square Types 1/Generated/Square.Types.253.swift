public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FelicaDetails: Hashable, Sendable, JSON.Coded {
        public var terminalId: String?
        public var felicaMaskedCardNumber: String?
        public var felicaBrand: Square.FelicaDetails.FelicaBrand?

        public init(terminalId: String? = nil, felicaMaskedCardNumber: String? = nil, felicaBrand: Square.FelicaDetails.FelicaBrand? = nil) {
            self.terminalId = terminalId
            self.felicaMaskedCardNumber = felicaMaskedCardNumber
            self.felicaBrand = felicaBrand
        }
    }
}

extension Square.FelicaDetails.FelicaBrand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "FELICA_ID": .felicaId
            case "FELICA_TRANSPORTATION": .felicaTransportation
            case "FELICA_QP": .felicaQp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .felicaId: "FELICA_ID"
        case .felicaTransportation: "FELICA_TRANSPORTATION"
        case .felicaQp: "FELICA_QP"
        case .other(let value): value
        }
    }
}

extension Square.FelicaDetails {
    public enum FelicaBrand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case felicaId
        case felicaTransportation
        case felicaQp
        case other(String)
    }
}

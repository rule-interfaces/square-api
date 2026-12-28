public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskEvaluation: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var riskLevel: Square.RiskEvaluation.RiskLevel?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, riskLevel: Square.RiskEvaluation.RiskLevel? = nil) {
            self.createdAt = createdAt
            self.riskLevel = riskLevel
        }
    }
}

extension Square.RiskEvaluation.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "NORMAL": .normal
            case "MODERATE": .moderate
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .normal: "NORMAL"
        case .moderate: "MODERATE"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Square.RiskEvaluation {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case normal
        case moderate
        case high
        case other(String)
    }
}

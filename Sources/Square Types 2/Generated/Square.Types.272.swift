public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgram: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Square.LoyaltyProgram.Status?
        public var rewardTiers: [Square.LoyaltyProgramRewardTier]?
        public var expirationPolicy: Square.LoyaltyProgramExpirationPolicy?
        public var terminology: Square.LoyaltyProgramTerminology?
        public var locationIds: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var accrualRules: [Square.LoyaltyProgramAccrualRule]?

        public init(
            id: String? = nil,
            status: Square.LoyaltyProgram.Status? = nil,
            rewardTiers: [Square.LoyaltyProgramRewardTier]? = nil,
            expirationPolicy: Square.LoyaltyProgramExpirationPolicy? = nil,
            terminology: Square.LoyaltyProgramTerminology? = nil,
            locationIds: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accrualRules: [Square.LoyaltyProgramAccrualRule]? = nil
        ) {
            self.id = id
            self.status = status
            self.rewardTiers = rewardTiers
            self.expirationPolicy = expirationPolicy
            self.terminology = terminology
            self.locationIds = locationIds
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accrualRules = accrualRules
        }
    }
}

extension Square.LoyaltyProgram.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INACTIVE": .inactive
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "INACTIVE"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyProgram {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case active
        case other(String)
    }
}

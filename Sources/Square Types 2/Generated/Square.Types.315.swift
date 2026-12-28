public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyProgramRewardTier: Hashable, Sendable, JSON.Coded {
        public var points: Int64
        public var pricingRuleReference: Square.CatalogObjectReference
        public var id: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(points: Int64, pricingRuleReference: Square.CatalogObjectReference, id: String? = nil, name: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.points = points
            self.pricingRuleReference = pricingRuleReference
            self.id = id
            self.name = name
            self.createdAt = createdAt
        }
    }
}

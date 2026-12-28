public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyPromotionIncentive: Hashable, Sendable, JSON.Coded {
        public var type: Square.LoyaltyPromotionIncentive.TypeValue
        public var pointsMultiplierData: Square.LoyaltyPromotionIncentivePointsMultiplierData?
        public var pointsAdditionData: Square.LoyaltyPromotionIncentivePointsAdditionData?

        public init(
            type: Square.LoyaltyPromotionIncentive.TypeValue,
            pointsMultiplierData: Square.LoyaltyPromotionIncentivePointsMultiplierData? = nil,
            pointsAdditionData: Square.LoyaltyPromotionIncentivePointsAdditionData? = nil
        ) {
            self.type = type
            self.pointsMultiplierData = pointsMultiplierData
            self.pointsAdditionData = pointsAdditionData
        }
    }
}

extension Square.LoyaltyPromotionIncentive.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POINTS_MULTIPLIER": .pointsMultiplier
            case "POINTS_ADDITION": .pointsAddition
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointsMultiplier: "POINTS_MULTIPLIER"
        case .pointsAddition: "POINTS_ADDITION"
        case .other(let value): value
        }
    }
}

extension Square.LoyaltyPromotionIncentive {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointsMultiplier
        case pointsAddition
        case other(String)
    }
}

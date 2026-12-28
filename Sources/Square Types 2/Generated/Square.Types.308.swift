public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPhase: Hashable, Sendable, JSON.Coded {
        public var cadence: Square.SubscriptionPhase.Cadence
        public var uid: String?
        public var periods: Int64?
        public var recurringPriceMoney: Square.Money?
        public var ordinal: Int64?
        public var pricing: Square.SubscriptionPricing?

        public init(
            cadence: Square.SubscriptionPhase.Cadence,
            uid: String? = nil,
            periods: Int64? = nil,
            recurringPriceMoney: Square.Money? = nil,
            ordinal: Int64? = nil,
            pricing: Square.SubscriptionPricing? = nil
        ) {
            self.cadence = cadence
            self.uid = uid
            self.periods = periods
            self.recurringPriceMoney = recurringPriceMoney
            self.ordinal = ordinal
            self.pricing = pricing
        }
    }
}

extension Square.SubscriptionPhase.Cadence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "WEEKLY": .weekly
            case "EVERY_TWO_WEEKS": .everyTwoWeeks
            case "THIRTY_DAYS": .thirtyDays
            case "SIXTY_DAYS": .sixtyDays
            case "NINETY_DAYS": .ninetyDays
            case "MONTHLY": .monthly
            case "EVERY_TWO_MONTHS": .everyTwoMonths
            case "QUARTERLY": .quarterly
            case "EVERY_FOUR_MONTHS": .everyFourMonths
            case "EVERY_SIX_MONTHS": .everySixMonths
            case "ANNUAL": .annual
            case "EVERY_TWO_YEARS": .everyTwoYears
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .everyTwoWeeks: "EVERY_TWO_WEEKS"
        case .thirtyDays: "THIRTY_DAYS"
        case .sixtyDays: "SIXTY_DAYS"
        case .ninetyDays: "NINETY_DAYS"
        case .monthly: "MONTHLY"
        case .everyTwoMonths: "EVERY_TWO_MONTHS"
        case .quarterly: "QUARTERLY"
        case .everyFourMonths: "EVERY_FOUR_MONTHS"
        case .everySixMonths: "EVERY_SIX_MONTHS"
        case .annual: "ANNUAL"
        case .everyTwoYears: "EVERY_TWO_YEARS"
        case .other(let value): value
        }
    }
}

extension Square.SubscriptionPhase {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case everyTwoWeeks
        case thirtyDays
        case sixtyDays
        case ninetyDays
        case monthly
        case everyTwoMonths
        case quarterly
        case everyFourMonths
        case everySixMonths
        case annual
        case everyTwoYears
        case other(String)
    }
}

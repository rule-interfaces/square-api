public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogModifier: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var priceMoney: Square.Money?
        public var onByDefault: Bool?
        public var ordinal: Int64?
        public var modifierListId: String?
        public var locationOverrides: [Square.ModifierLocationOverrides]?
        public var kitchenName: String?
        public var imageId: String?
        public var hiddenOnline: Bool?
        public var childModifierListIds: [String]?
        public var kitchenColor: Square.CatalogModifier.KitchenColor?

        public init(
            name: String? = nil,
            priceMoney: Square.Money? = nil,
            onByDefault: Bool? = nil,
            ordinal: Int64? = nil,
            modifierListId: String? = nil,
            locationOverrides: [Square.ModifierLocationOverrides]? = nil,
            kitchenName: String? = nil,
            imageId: String? = nil,
            hiddenOnline: Bool? = nil,
            childModifierListIds: [String]? = nil,
            kitchenColor: Square.CatalogModifier.KitchenColor? = nil
        ) {
            self.name = name
            self.priceMoney = priceMoney
            self.onByDefault = onByDefault
            self.ordinal = ordinal
            self.modifierListId = modifierListId
            self.locationOverrides = locationOverrides
            self.kitchenName = kitchenName
            self.imageId = imageId
            self.hiddenOnline = hiddenOnline
            self.childModifierListIds = childModifierListIds
            self.kitchenColor = kitchenColor
        }
    }
}

extension Square.CatalogModifier.KitchenColor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BURGUNDY": .burgundy
            case "TAUPE": .taupe
            case "BROWN": .brown
            case "FOREST": .forest
            case "TEAL": .teal
            case "SKY": .sky
            case "ORANGE": .orange
            case "YELLOW": .yellow
            case "GREEN": .green
            case "BLUE": .blue
            case "PURPLE": .purple
            case "PINK": .pink
            case "GOLD": .gold
            case "BURGUNDY_DARK": .burgundyDark
            case "RED_DARK": .redDark
            case "BROWN_DARK": .brownDark
            case "FOREST_DARK": .forestDark
            case "BLUE_BRIGHT": .blueBright
            case "PURPLE_DARK": .purpleDark
            case "PINK_BRIGHT": .pinkBright
            case "ORANGE_DARK": .orangeDark
            case "SKY_DARK": .skyDark
            case "PURPLE_MID": .purpleMid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .burgundy: "BURGUNDY"
        case .taupe: "TAUPE"
        case .brown: "BROWN"
        case .forest: "FOREST"
        case .teal: "TEAL"
        case .sky: "SKY"
        case .orange: "ORANGE"
        case .yellow: "YELLOW"
        case .green: "GREEN"
        case .blue: "BLUE"
        case .purple: "PURPLE"
        case .pink: "PINK"
        case .gold: "GOLD"
        case .burgundyDark: "BURGUNDY_DARK"
        case .redDark: "RED_DARK"
        case .brownDark: "BROWN_DARK"
        case .forestDark: "FOREST_DARK"
        case .blueBright: "BLUE_BRIGHT"
        case .purpleDark: "PURPLE_DARK"
        case .pinkBright: "PINK_BRIGHT"
        case .orangeDark: "ORANGE_DARK"
        case .skyDark: "SKY_DARK"
        case .purpleMid: "PURPLE_MID"
        case .other(let value): value
        }
    }
}

extension Square.CatalogModifier {
    public enum KitchenColor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case burgundy
        case taupe
        case brown
        case forest
        case teal
        case sky
        case orange
        case yellow
        case green
        case blue
        case purple
        case pink
        case gold
        case burgundyDark
        case redDark
        case brownDark
        case forestDark
        case blueBright
        case purpleDark
        case pinkBright
        case orangeDark
        case skyDark
        case purpleMid
        case other(String)
    }
}

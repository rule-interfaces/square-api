public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutLocationSettingsBranding: Hashable, Sendable, JSON.Coded {
        public var headerType: Square.CheckoutLocationSettingsBranding.HeaderType?
        public var buttonColor: String?
        public var buttonShape: Square.CheckoutLocationSettingsBranding.ButtonShape?

        public init(headerType: Square.CheckoutLocationSettingsBranding.HeaderType? = nil, buttonColor: String? = nil, buttonShape: Square.CheckoutLocationSettingsBranding.ButtonShape? = nil) {
            self.headerType = headerType
            self.buttonColor = buttonColor
            self.buttonShape = buttonShape
        }
    }
}

extension Square.CheckoutLocationSettingsBranding.HeaderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS_NAME": .businessName
            case "FRAMED_LOGO": .framedLogo
            case "FULL_WIDTH_LOGO": .fullWidthLogo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessName: "BUSINESS_NAME"
        case .framedLogo: "FRAMED_LOGO"
        case .fullWidthLogo: "FULL_WIDTH_LOGO"
        case .other(let value): value
        }
    }
}

extension Square.CheckoutLocationSettingsBranding.ButtonShape {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SQUARED": .squared
            case "ROUNDED": .rounded
            case "PILL": .pill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .squared: "SQUARED"
        case .rounded: "ROUNDED"
        case .pill: "PILL"
        case .other(let value): value
        }
    }
}

extension Square.CheckoutLocationSettingsBranding {
    public enum HeaderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessName
        case framedLogo
        case fullWidthLogo
        case other(String)
    }
}

extension Square.CheckoutLocationSettingsBranding {
    public enum ButtonShape: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case squared
        case rounded
        case pill
        case other(String)
    }
}

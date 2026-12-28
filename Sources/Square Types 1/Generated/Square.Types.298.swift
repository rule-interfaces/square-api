public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceComponentDetailsBatteryDetails: Hashable, Sendable, JSON.Coded {
        public var visiblePercent: Int64?
        public var externalPower: Square.DeviceComponentDetailsBatteryDetails.ExternalPower?

        public init(visiblePercent: Int64? = nil, externalPower: Square.DeviceComponentDetailsBatteryDetails.ExternalPower? = nil) {
            self.visiblePercent = visiblePercent
            self.externalPower = externalPower
        }
    }
}

extension Square.DeviceComponentDetailsBatteryDetails.ExternalPower {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVAILABLE_CHARGING": .availableCharging
            case "AVAILABLE_NOT_IN_USE": .availableNotInUse
            case "UNAVAILABLE": .unavailable
            case "AVAILABLE_INSUFFICIENT": .availableInsufficient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .availableCharging: "AVAILABLE_CHARGING"
        case .availableNotInUse: "AVAILABLE_NOT_IN_USE"
        case .unavailable: "UNAVAILABLE"
        case .availableInsufficient: "AVAILABLE_INSUFFICIENT"
        case .other(let value): value
        }
    }
}

extension Square.DeviceComponentDetailsBatteryDetails {
    public enum ExternalPower: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case availableCharging
        case availableNotInUse
        case unavailable
        case availableInsufficient
        case other(String)
    }
}

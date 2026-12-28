public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Component: Hashable, Sendable, JSON.Coded {
        public var type: Square.Component.TypeValue
        public var applicationDetails: Square.DeviceComponentDetailsApplicationDetails?
        public var cardReaderDetails: Square.DeviceComponentDetailsCardReaderDetails?
        public var batteryDetails: Square.DeviceComponentDetailsBatteryDetails?
        public var wifiDetails: Square.DeviceComponentDetailsWiFiDetails?
        public var ethernetDetails: Square.DeviceComponentDetailsEthernetDetails?

        public init(
            type: Square.Component.TypeValue,
            applicationDetails: Square.DeviceComponentDetailsApplicationDetails? = nil,
            cardReaderDetails: Square.DeviceComponentDetailsCardReaderDetails? = nil,
            batteryDetails: Square.DeviceComponentDetailsBatteryDetails? = nil,
            wifiDetails: Square.DeviceComponentDetailsWiFiDetails? = nil,
            ethernetDetails: Square.DeviceComponentDetailsEthernetDetails? = nil
        ) {
            self.type = type
            self.applicationDetails = applicationDetails
            self.cardReaderDetails = cardReaderDetails
            self.batteryDetails = batteryDetails
            self.wifiDetails = wifiDetails
            self.ethernetDetails = ethernetDetails
        }
    }
}

extension Square.Component.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLICATION": .application
            case "CARD_READER": .cardReader
            case "BATTERY": .battery
            case "WIFI": .wifi
            case "ETHERNET": .ethernet
            case "PRINTER": .printer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "APPLICATION"
        case .cardReader: "CARD_READER"
        case .battery: "BATTERY"
        case .wifi: "WIFI"
        case .ethernet: "ETHERNET"
        case .printer: "PRINTER"
        case .other(let value): value
        }
    }
}

extension Square.Component {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case cardReader
        case battery
        case wifi
        case ethernet
        case printer
        case other(String)
    }
}

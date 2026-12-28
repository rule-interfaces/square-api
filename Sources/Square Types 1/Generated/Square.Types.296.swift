public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceComponentDetailsApplicationDetails: Hashable, Sendable, JSON.Coded {
        public var applicationType: Square.DeviceComponentDetailsApplicationDetails.ApplicationType?
        public var version: String?
        public var sessionLocation: String?
        public var deviceCodeId: String?

        public init(applicationType: Square.DeviceComponentDetailsApplicationDetails.ApplicationType? = nil, version: String? = nil, sessionLocation: String? = nil, deviceCodeId: String? = nil) {
            self.applicationType = applicationType
            self.version = version
            self.sessionLocation = sessionLocation
            self.deviceCodeId = deviceCodeId
        }
    }
}

extension Square.DeviceComponentDetailsApplicationDetails.ApplicationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SQUARE_POS": .squarePos
            case "RETAIL": .retail
            case "RESTAURANT": .restaurant
            case "INVOICES": .invoices
            case "APPOINTMENTS": .appointments
            case "KDS": .kds
            case "TERMINAL_API": .terminalApi
            case "READER_SDK": .readerSdk
            case "FNB_KIOSK": .fnbKiosk
            case "KIOSK": .kiosk
            case "SQUID_KIOSK": .squidKiosk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .squarePos: "SQUARE_POS"
        case .retail: "RETAIL"
        case .restaurant: "RESTAURANT"
        case .invoices: "INVOICES"
        case .appointments: "APPOINTMENTS"
        case .kds: "KDS"
        case .terminalApi: "TERMINAL_API"
        case .readerSdk: "READER_SDK"
        case .fnbKiosk: "FNB_KIOSK"
        case .kiosk: "KIOSK"
        case .squidKiosk: "SQUID_KIOSK"
        case .other(let value): value
        }
    }
}

extension Square.DeviceComponentDetailsApplicationDetails {
    public enum ApplicationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case squarePos
        case retail
        case restaurant
        case invoices
        case appointments
        case kds
        case terminalApi
        case readerSdk
        case fnbKiosk
        case kiosk
        case squidKiosk
        case other(String)
    }
}

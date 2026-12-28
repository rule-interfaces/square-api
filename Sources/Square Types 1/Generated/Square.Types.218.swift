public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAttributes: Hashable, Sendable, JSON.Coded {
        public var type: Square.DeviceAttributes.TypeValue
        public var manufacturer: String
        public var model: String?
        public var name: String?
        public var manufacturersId: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?
        public var merchantToken: String?

        public init(
            type: Square.DeviceAttributes.TypeValue,
            manufacturer: String,
            model: String? = nil,
            name: String? = nil,
            manufacturersId: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil,
            merchantToken: String? = nil
        ) {
            self.type = type
            self.manufacturer = manufacturer
            self.model = model
            self.name = name
            self.manufacturersId = manufacturersId
            self.updatedAt = updatedAt
            self.version = version
            self.merchantToken = merchantToken
        }
    }
}

extension Square.DeviceAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TERMINAL": .terminal
            case "REGISTER": .register
            case "IOS": .ios
            case "ANDROID": .android
            case "HANDHELD": .handheld
            case "KIOSK": .kiosk
            case "SOLO_STATION": .soloStation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .terminal: "TERMINAL"
        case .register: "REGISTER"
        case .ios: "IOS"
        case .android: "ANDROID"
        case .handheld: "HANDHELD"
        case .kiosk: "KIOSK"
        case .soloStation: "SOLO_STATION"
        case .other(let value): value
        }
    }
}

extension Square.DeviceAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case terminal
        case register
        case ios
        case android
        case handheld
        case kiosk
        case soloStation
        case other(String)
    }
}

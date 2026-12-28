public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceCode: Hashable, Sendable, JSON.Coded {
        public let productType: Square.DeviceCode.ProductType
        public var id: String?
        public var name: String?
        public var code: String?
        public var deviceId: String?
        public var locationId: String?
        public var status: Square.DeviceCode.Status?
        public var pairBy: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statusChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pairedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            name: String? = nil,
            code: String? = nil,
            deviceId: String? = nil,
            locationId: String? = nil,
            status: Square.DeviceCode.Status? = nil,
            pairBy: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statusChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pairedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.code = code
            self.deviceId = deviceId
            self.locationId = locationId
            self.status = status
            self.pairBy = pairBy
            self.createdAt = createdAt
            self.statusChangedAt = statusChangedAt
            self.pairedAt = pairedAt
            self.productType = .terminalApi
        }

        private init(
            productType: Square.DeviceCode.ProductType,
            id: String?,
            name: String?,
            code: String?,
            deviceId: String?,
            locationId: String?,
            status: Square.DeviceCode.Status?,
            pairBy: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            statusChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            pairedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.productType = productType
            self.id = id
            self.name = name
            self.code = code
            self.deviceId = deviceId
            self.locationId = locationId
            self.status = status
            self.pairBy = pairBy
            self.createdAt = createdAt
            self.statusChangedAt = statusChangedAt
            self.pairedAt = pairedAt
        }
    }
}

extension Square.DeviceCode.ProductType {
    public var description: String { rawValue }
}

extension Square.DeviceCode.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "UNPAIRED": .unpaired
            case "PAIRED": .paired
            case "EXPIRED": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .unpaired: "UNPAIRED"
        case .paired: "PAIRED"
        case .expired: "EXPIRED"
        case .other(let value): value
        }
    }
}

extension Square.DeviceCode {
    public enum ProductType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalApi = "TERMINAL_API"
    }
}

extension Square.DeviceCode {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case unpaired
        case paired
        case expired
        case other(String)
    }
}

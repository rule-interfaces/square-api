public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceComponentDetailsWiFiDetails: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var ssid: String?
        public var ipAddressV4: String?
        public var secureConnection: String?
        public var signalStrength: Square.DeviceComponentDetailsMeasurement?
        public var macAddress: String?

        public init(
            active: Bool? = nil,
            ssid: String? = nil,
            ipAddressV4: String? = nil,
            secureConnection: String? = nil,
            signalStrength: Square.DeviceComponentDetailsMeasurement? = nil,
            macAddress: String? = nil
        ) {
            self.active = active
            self.ssid = ssid
            self.ipAddressV4 = ipAddressV4
            self.secureConnection = secureConnection
            self.signalStrength = signalStrength
            self.macAddress = macAddress
        }
    }
}

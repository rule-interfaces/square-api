public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceMetadata: Hashable, Sendable, JSON.Coded {
        public var batteryPercentage: String?
        public var chargingState: String?
        public var locationId: String?
        public var merchantId: String?
        public var networkConnectionType: String?
        public var paymentRegion: String?
        public var serialNumber: String?
        public var osVersion: String?
        public var appVersion: String?
        public var wifiNetworkName: String?
        public var wifiNetworkStrength: String?
        public var ipAddress: String?

        public init(
            batteryPercentage: String? = nil,
            chargingState: String? = nil,
            locationId: String? = nil,
            merchantId: String? = nil,
            networkConnectionType: String? = nil,
            paymentRegion: String? = nil,
            serialNumber: String? = nil,
            osVersion: String? = nil,
            appVersion: String? = nil,
            wifiNetworkName: String? = nil,
            wifiNetworkStrength: String? = nil,
            ipAddress: String? = nil
        ) {
            self.batteryPercentage = batteryPercentage
            self.chargingState = chargingState
            self.locationId = locationId
            self.merchantId = merchantId
            self.networkConnectionType = networkConnectionType
            self.paymentRegion = paymentRegion
            self.serialNumber = serialNumber
            self.osVersion = osVersion
            self.appVersion = appVersion
            self.wifiNetworkName = wifiNetworkName
            self.wifiNetworkStrength = wifiNetworkStrength
            self.ipAddress = ipAddress
        }
    }
}

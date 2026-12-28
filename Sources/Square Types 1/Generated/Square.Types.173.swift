public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceDetails: Hashable, Sendable, JSON.Coded {
        public var deviceId: String?
        public var deviceInstallationId: String?
        public var deviceName: String?

        public init(deviceId: String? = nil, deviceInstallationId: String? = nil, deviceName: String? = nil) {
            self.deviceId = deviceId
            self.deviceInstallationId = deviceInstallationId
            self.deviceName = deviceName
        }
    }
}

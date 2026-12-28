public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceComponentDetailsEthernetDetails: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var ipAddressV4: String?
        public var macAddress: String?

        public init(active: Bool? = nil, ipAddressV4: String? = nil, macAddress: String? = nil) {
            self.active = active
            self.ipAddressV4 = ipAddressV4
            self.macAddress = macAddress
        }
    }
}

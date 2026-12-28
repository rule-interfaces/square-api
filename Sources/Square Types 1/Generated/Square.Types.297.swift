public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceComponentDetailsCardReaderDetails: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

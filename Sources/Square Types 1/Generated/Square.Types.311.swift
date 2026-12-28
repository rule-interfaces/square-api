public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceComponentDetailsMeasurement: Hashable, Sendable, JSON.Coded {
        public var value: Int64?

        public init(value: Int64? = nil) {
            self.value = value
        }
    }
}

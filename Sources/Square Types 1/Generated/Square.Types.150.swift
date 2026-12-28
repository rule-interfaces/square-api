public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coordinates: Hashable, Sendable, JSON.Coded {
        public var latitude: Double?
        public var longitude: Double?

        public init(latitude: Double? = nil, longitude: Double? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

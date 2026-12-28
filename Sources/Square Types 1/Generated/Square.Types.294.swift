public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementUnitCustom: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var abbreviation: String

        public init(name: String, abbreviation: String) {
            self.name = name
            self.abbreviation = abbreviation
        }
    }
}

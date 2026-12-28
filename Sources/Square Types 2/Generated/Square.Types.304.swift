public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardUnitDescription: Hashable, Sendable, JSON.Coded {
        public var unit: Square.MeasurementUnit?
        public var name: String?
        public var abbreviation: String?

        public init(unit: Square.MeasurementUnit? = nil, name: String? = nil, abbreviation: String? = nil) {
            self.unit = unit
            self.name = name
            self.abbreviation = abbreviation
        }
    }
}

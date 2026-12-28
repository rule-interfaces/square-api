public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogMeasurementUnit: Hashable, Sendable, JSON.Coded {
        public var measurementUnit: Square.MeasurementUnit?
        public var precision: Int64?

        public init(measurementUnit: Square.MeasurementUnit? = nil, precision: Int64? = nil) {
            self.measurementUnit = measurementUnit
            self.precision = precision
        }
    }
}

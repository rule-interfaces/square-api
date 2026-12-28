public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderQuantityUnit: Hashable, Sendable, JSON.Coded {
        public var measurementUnit: Square.MeasurementUnit?
        public var precision: Int64?
        public var catalogObjectId: String?
        public var catalogVersion: Int64?

        public init(measurementUnit: Square.MeasurementUnit? = nil, precision: Int64? = nil, catalogObjectId: String? = nil, catalogVersion: Int64? = nil) {
            self.measurementUnit = measurementUnit
            self.precision = precision
            self.catalogObjectId = catalogObjectId
            self.catalogVersion = catalogVersion
        }
    }
}

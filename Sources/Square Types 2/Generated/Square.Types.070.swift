public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryChange: Hashable, Sendable, JSON.Coded {
        public var type: Square.InventoryChange.TypeValue?
        public var physicalCount: Square.InventoryPhysicalCount?
        public var adjustment: Square.InventoryAdjustment?
        public var measurementUnit: Square.CatalogMeasurementUnit?
        public var measurementUnitId: String?

        @inline(never)
        public init(
            type: Square.InventoryChange.TypeValue? = nil,
            physicalCount: Square.InventoryPhysicalCount? = nil,
            adjustment: Square.InventoryAdjustment? = nil,
            measurementUnit: Square.CatalogMeasurementUnit? = nil,
            measurementUnitId: String? = nil
        ) {
            self.type = type
            self.physicalCount = physicalCount
            self.adjustment = adjustment
            self.measurementUnit = measurementUnit
            self.measurementUnitId = measurementUnitId
        }
    }
}

extension Square.InventoryChange.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHYSICAL_COUNT": .physicalCount
            case "ADJUSTMENT": .adjustment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physicalCount: "PHYSICAL_COUNT"
        case .adjustment: "ADJUSTMENT"
        case .other(let value): value
        }
    }
}

extension Square.InventoryChange {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physicalCount
        case adjustment
        case other(String)
    }
}

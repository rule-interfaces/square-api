public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementUnit: Hashable, Sendable, JSON.Coded {
        public var customUnit: Square.MeasurementUnitCustom?
        public var areaUnit: Square.MeasurementUnit.AreaUnit?
        public var lengthUnit: Square.MeasurementUnit.LengthUnit?
        public var volumeUnit: Square.MeasurementUnit.VolumeUnit?
        public var weightUnit: Square.MeasurementUnit.WeightUnit?
        public var genericUnit: String?
        public var timeUnit: Square.MeasurementUnit.TimeUnit?
        public var type: Square.MeasurementUnit.TypeValue?

        public init(
            customUnit: Square.MeasurementUnitCustom? = nil,
            areaUnit: Square.MeasurementUnit.AreaUnit? = nil,
            lengthUnit: Square.MeasurementUnit.LengthUnit? = nil,
            volumeUnit: Square.MeasurementUnit.VolumeUnit? = nil,
            weightUnit: Square.MeasurementUnit.WeightUnit? = nil,
            genericUnit: String? = nil,
            timeUnit: Square.MeasurementUnit.TimeUnit? = nil,
            type: Square.MeasurementUnit.TypeValue? = nil
        ) {
            self.customUnit = customUnit
            self.areaUnit = areaUnit
            self.lengthUnit = lengthUnit
            self.volumeUnit = volumeUnit
            self.weightUnit = weightUnit
            self.genericUnit = genericUnit
            self.timeUnit = timeUnit
            self.type = type
        }
    }
}

extension Square.MeasurementUnit.AreaUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMPERIAL_ACRE": .imperialAcre
            case "IMPERIAL_SQUARE_INCH": .imperialSquareInch
            case "IMPERIAL_SQUARE_FOOT": .imperialSquareFoot
            case "IMPERIAL_SQUARE_YARD": .imperialSquareYard
            case "IMPERIAL_SQUARE_MILE": .imperialSquareMile
            case "METRIC_SQUARE_CENTIMETER": .metricSquareCentimeter
            case "METRIC_SQUARE_METER": .metricSquareMeter
            case "METRIC_SQUARE_KILOMETER": .metricSquareKilometer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imperialAcre: "IMPERIAL_ACRE"
        case .imperialSquareInch: "IMPERIAL_SQUARE_INCH"
        case .imperialSquareFoot: "IMPERIAL_SQUARE_FOOT"
        case .imperialSquareYard: "IMPERIAL_SQUARE_YARD"
        case .imperialSquareMile: "IMPERIAL_SQUARE_MILE"
        case .metricSquareCentimeter: "METRIC_SQUARE_CENTIMETER"
        case .metricSquareMeter: "METRIC_SQUARE_METER"
        case .metricSquareKilometer: "METRIC_SQUARE_KILOMETER"
        case .other(let value): value
        }
    }
}

extension Square.MeasurementUnit.LengthUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMPERIAL_INCH": .imperialInch
            case "IMPERIAL_FOOT": .imperialFoot
            case "IMPERIAL_YARD": .imperialYard
            case "IMPERIAL_MILE": .imperialMile
            case "METRIC_MILLIMETER": .metricMillimeter
            case "METRIC_CENTIMETER": .metricCentimeter
            case "METRIC_METER": .metricMeter
            case "METRIC_KILOMETER": .metricKilometer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imperialInch: "IMPERIAL_INCH"
        case .imperialFoot: "IMPERIAL_FOOT"
        case .imperialYard: "IMPERIAL_YARD"
        case .imperialMile: "IMPERIAL_MILE"
        case .metricMillimeter: "METRIC_MILLIMETER"
        case .metricCentimeter: "METRIC_CENTIMETER"
        case .metricMeter: "METRIC_METER"
        case .metricKilometer: "METRIC_KILOMETER"
        case .other(let value): value
        }
    }
}

extension Square.MeasurementUnit.VolumeUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERIC_FLUID_OUNCE": .genericFluidOunce
            case "GENERIC_SHOT": .genericShot
            case "GENERIC_CUP": .genericCup
            case "GENERIC_PINT": .genericPint
            case "GENERIC_QUART": .genericQuart
            case "GENERIC_GALLON": .genericGallon
            case "IMPERIAL_CUBIC_INCH": .imperialCubicInch
            case "IMPERIAL_CUBIC_FOOT": .imperialCubicFoot
            case "IMPERIAL_CUBIC_YARD": .imperialCubicYard
            case "METRIC_MILLILITER": .metricMilliliter
            case "METRIC_LITER": .metricLiter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericFluidOunce: "GENERIC_FLUID_OUNCE"
        case .genericShot: "GENERIC_SHOT"
        case .genericCup: "GENERIC_CUP"
        case .genericPint: "GENERIC_PINT"
        case .genericQuart: "GENERIC_QUART"
        case .genericGallon: "GENERIC_GALLON"
        case .imperialCubicInch: "IMPERIAL_CUBIC_INCH"
        case .imperialCubicFoot: "IMPERIAL_CUBIC_FOOT"
        case .imperialCubicYard: "IMPERIAL_CUBIC_YARD"
        case .metricMilliliter: "METRIC_MILLILITER"
        case .metricLiter: "METRIC_LITER"
        case .other(let value): value
        }
    }
}

extension Square.MeasurementUnit.WeightUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMPERIAL_WEIGHT_OUNCE": .imperialWeightOunce
            case "IMPERIAL_POUND": .imperialPound
            case "IMPERIAL_STONE": .imperialStone
            case "METRIC_MILLIGRAM": .metricMilligram
            case "METRIC_GRAM": .metricGram
            case "METRIC_KILOGRAM": .metricKilogram
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imperialWeightOunce: "IMPERIAL_WEIGHT_OUNCE"
        case .imperialPound: "IMPERIAL_POUND"
        case .imperialStone: "IMPERIAL_STONE"
        case .metricMilligram: "METRIC_MILLIGRAM"
        case .metricGram: "METRIC_GRAM"
        case .metricKilogram: "METRIC_KILOGRAM"
        case .other(let value): value
        }
    }
}

extension Square.MeasurementUnit.TimeUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERIC_MILLISECOND": .genericMillisecond
            case "GENERIC_SECOND": .genericSecond
            case "GENERIC_MINUTE": .genericMinute
            case "GENERIC_HOUR": .genericHour
            case "GENERIC_DAY": .genericDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericMillisecond: "GENERIC_MILLISECOND"
        case .genericSecond: "GENERIC_SECOND"
        case .genericMinute: "GENERIC_MINUTE"
        case .genericHour: "GENERIC_HOUR"
        case .genericDay: "GENERIC_DAY"
        case .other(let value): value
        }
    }
}

extension Square.MeasurementUnit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_CUSTOM": .typeCustom
            case "TYPE_AREA": .typeArea
            case "TYPE_LENGTH": .typeLength
            case "TYPE_VOLUME": .typeVolume
            case "TYPE_WEIGHT": .typeWeight
            case "TYPE_GENERIC": .typeGeneric
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeCustom: "TYPE_CUSTOM"
        case .typeArea: "TYPE_AREA"
        case .typeLength: "TYPE_LENGTH"
        case .typeVolume: "TYPE_VOLUME"
        case .typeWeight: "TYPE_WEIGHT"
        case .typeGeneric: "TYPE_GENERIC"
        case .other(let value): value
        }
    }
}

extension Square.MeasurementUnit {
    public enum AreaUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imperialAcre
        case imperialSquareInch
        case imperialSquareFoot
        case imperialSquareYard
        case imperialSquareMile
        case metricSquareCentimeter
        case metricSquareMeter
        case metricSquareKilometer
        case other(String)
    }
}

extension Square.MeasurementUnit {
    public enum LengthUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imperialInch
        case imperialFoot
        case imperialYard
        case imperialMile
        case metricMillimeter
        case metricCentimeter
        case metricMeter
        case metricKilometer
        case other(String)
    }
}

extension Square.MeasurementUnit {
    public enum VolumeUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericFluidOunce
        case genericShot
        case genericCup
        case genericPint
        case genericQuart
        case genericGallon
        case imperialCubicInch
        case imperialCubicFoot
        case imperialCubicYard
        case metricMilliliter
        case metricLiter
        case other(String)
    }
}

extension Square.MeasurementUnit {
    public enum WeightUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imperialWeightOunce
        case imperialPound
        case imperialStone
        case metricMilligram
        case metricGram
        case metricKilogram
        case other(String)
    }
}

extension Square.MeasurementUnit {
    public enum TimeUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericMillisecond
        case genericSecond
        case genericMinute
        case genericHour
        case genericDay
        case other(String)
    }
}

extension Square.MeasurementUnit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeCustom
        case typeArea
        case typeLength
        case typeVolume
        case typeWeight
        case typeGeneric
        case other(String)
    }
}

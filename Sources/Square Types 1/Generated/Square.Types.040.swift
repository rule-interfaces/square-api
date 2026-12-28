public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkweekConfig: Hashable, Sendable, JSON.Coded {
        public var startOfWeek: Square.WorkweekConfig.StartOfWeek
        public var startOfDayLocalTime: String
        public var id: String?
        public var version: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            startOfWeek: Square.WorkweekConfig.StartOfWeek,
            startOfDayLocalTime: String,
            id: String? = nil,
            version: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.startOfWeek = startOfWeek
            self.startOfDayLocalTime = startOfDayLocalTime
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Square.WorkweekConfig.StartOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MON": .mon
            case "TUE": .tue
            case "WED": .wed
            case "THU": .thu
            case "FRI": .fri
            case "SAT": .sat
            case "SUN": .sun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mon: "MON"
        case .tue: "TUE"
        case .wed: "WED"
        case .thu: "THU"
        case .fri: "FRI"
        case .sat: "SAT"
        case .sun: "SUN"
        case .other(let value): value
        }
    }
}

extension Square.WorkweekConfig {
    public enum StartOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mon
        case tue
        case wed
        case thu
        case fri
        case sat
        case sun
        case other(String)
    }
}

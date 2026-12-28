public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessHoursPeriod: Hashable, Sendable, JSON.Coded {
        public var dayOfWeek: Square.BusinessHoursPeriod.DayOfWeek?
        public var startLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            dayOfWeek: Square.BusinessHoursPeriod.DayOfWeek? = nil,
            startLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endLocalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.dayOfWeek = dayOfWeek
            self.startLocalTime = startLocalTime
            self.endLocalTime = endLocalTime
        }
    }
}

extension Square.BusinessHoursPeriod.DayOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUN": .sun
            case "MON": .mon
            case "TUE": .tue
            case "WED": .wed
            case "THU": .thu
            case "FRI": .fri
            case "SAT": .sat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sun: "SUN"
        case .mon: "MON"
        case .tue: "TUE"
        case .wed: "WED"
        case .thu: "THU"
        case .fri: "FRI"
        case .sat: "SAT"
        case .other(let value): value
        }
    }
}

extension Square.BusinessHoursPeriod {
    public enum DayOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sun
        case mon
        case tue
        case wed
        case thu
        case fri
        case sat
        case other(String)
    }
}

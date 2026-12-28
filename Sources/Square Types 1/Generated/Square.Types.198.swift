public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessAppointmentSettings: Hashable, Sendable, JSON.Coded {
        public var locationTypes: [Square.BusinessAppointmentSettings.LocationTypes]?
        public var alignmentTime: Square.BusinessAppointmentSettings.AlignmentTime?
        public var minBookingLeadTimeSeconds: Int64?
        public var maxBookingLeadTimeSeconds: Int64?
        public var anyTeamMemberBookingEnabled: Bool?
        public var multipleServiceBookingEnabled: Bool?
        public var maxAppointmentsPerDayLimitType: Square.BusinessAppointmentSettings.MaxAppointmentsPerDayLimitType?
        public var maxAppointmentsPerDayLimit: Int64?
        public var cancellationWindowSeconds: Int64?
        public var cancellationFeeMoney: Square.Money?
        public var cancellationPolicy: Square.BusinessAppointmentSettings.CancellationPolicy?
        public var cancellationPolicyText: String?
        public var skipBookingFlowStaffSelection: Bool?

        public init(
            locationTypes: [Square.BusinessAppointmentSettings.LocationTypes]? = nil,
            alignmentTime: Square.BusinessAppointmentSettings.AlignmentTime? = nil,
            minBookingLeadTimeSeconds: Int64? = nil,
            maxBookingLeadTimeSeconds: Int64? = nil,
            anyTeamMemberBookingEnabled: Bool? = nil,
            multipleServiceBookingEnabled: Bool? = nil,
            maxAppointmentsPerDayLimitType: Square.BusinessAppointmentSettings.MaxAppointmentsPerDayLimitType? = nil,
            maxAppointmentsPerDayLimit: Int64? = nil,
            cancellationWindowSeconds: Int64? = nil,
            cancellationFeeMoney: Square.Money? = nil,
            cancellationPolicy: Square.BusinessAppointmentSettings.CancellationPolicy? = nil,
            cancellationPolicyText: String? = nil,
            skipBookingFlowStaffSelection: Bool? = nil
        ) {
            self.locationTypes = locationTypes
            self.alignmentTime = alignmentTime
            self.minBookingLeadTimeSeconds = minBookingLeadTimeSeconds
            self.maxBookingLeadTimeSeconds = maxBookingLeadTimeSeconds
            self.anyTeamMemberBookingEnabled = anyTeamMemberBookingEnabled
            self.multipleServiceBookingEnabled = multipleServiceBookingEnabled
            self.maxAppointmentsPerDayLimitType = maxAppointmentsPerDayLimitType
            self.maxAppointmentsPerDayLimit = maxAppointmentsPerDayLimit
            self.cancellationWindowSeconds = cancellationWindowSeconds
            self.cancellationFeeMoney = cancellationFeeMoney
            self.cancellationPolicy = cancellationPolicy
            self.cancellationPolicyText = cancellationPolicyText
            self.skipBookingFlowStaffSelection = skipBookingFlowStaffSelection
        }
    }
}

extension Square.BusinessAppointmentSettings.LocationTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS_LOCATION": .businessLocation
            case "CUSTOMER_LOCATION": .customerLocation
            case "PHONE": .phone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessLocation: "BUSINESS_LOCATION"
        case .customerLocation: "CUSTOMER_LOCATION"
        case .phone: "PHONE"
        case .other(let value): value
        }
    }
}

extension Square.BusinessAppointmentSettings.AlignmentTime {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_DURATION": .serviceDuration
            case "QUARTER_HOURLY": .quarterHourly
            case "HALF_HOURLY": .halfHourly
            case "HOURLY": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceDuration: "SERVICE_DURATION"
        case .quarterHourly: "QUARTER_HOURLY"
        case .halfHourly: "HALF_HOURLY"
        case .hourly: "HOURLY"
        case .other(let value): value
        }
    }
}

extension Square.BusinessAppointmentSettings.MaxAppointmentsPerDayLimitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PER_TEAM_MEMBER": .perTeamMember
            case "PER_LOCATION": .perLocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perTeamMember: "PER_TEAM_MEMBER"
        case .perLocation: "PER_LOCATION"
        case .other(let value): value
        }
    }
}

extension Square.BusinessAppointmentSettings.CancellationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLATION_TREATED_AS_NO_SHOW": .cancellationTreatedAsNoShow
            case "CUSTOM_POLICY": .customPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancellationTreatedAsNoShow: "CANCELLATION_TREATED_AS_NO_SHOW"
        case .customPolicy: "CUSTOM_POLICY"
        case .other(let value): value
        }
    }
}

extension Square.BusinessAppointmentSettings {
    public enum LocationTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessLocation
        case customerLocation
        case phone
        case other(String)
    }
}

extension Square.BusinessAppointmentSettings {
    public enum AlignmentTime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceDuration
        case quarterHourly
        case halfHourly
        case hourly
        case other(String)
    }
}

extension Square.BusinessAppointmentSettings {
    public enum MaxAppointmentsPerDayLimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perTeamMember
        case perLocation
        case other(String)
    }
}

extension Square.BusinessAppointmentSettings {
    public enum CancellationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancellationTreatedAsNoShow
        case customPolicy
        case other(String)
    }
}

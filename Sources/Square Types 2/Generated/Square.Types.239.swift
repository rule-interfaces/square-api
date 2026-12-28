public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessBookingProfile: Hashable, Sendable, JSON.Coded {
        public var sellerId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var bookingEnabled: Bool?
        public var customerTimezoneChoice: Square.BusinessBookingProfile.CustomerTimezoneChoice?
        public var bookingPolicy: Square.BusinessBookingProfile.BookingPolicy?
        public var allowUserCancel: Bool?
        public var businessAppointmentSettings: Square.BusinessAppointmentSettings?
        public var supportSellerLevelWrites: Bool?

        public init(
            sellerId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            bookingEnabled: Bool? = nil,
            customerTimezoneChoice: Square.BusinessBookingProfile.CustomerTimezoneChoice? = nil,
            bookingPolicy: Square.BusinessBookingProfile.BookingPolicy? = nil,
            allowUserCancel: Bool? = nil,
            businessAppointmentSettings: Square.BusinessAppointmentSettings? = nil,
            supportSellerLevelWrites: Bool? = nil
        ) {
            self.sellerId = sellerId
            self.createdAt = createdAt
            self.bookingEnabled = bookingEnabled
            self.customerTimezoneChoice = customerTimezoneChoice
            self.bookingPolicy = bookingPolicy
            self.allowUserCancel = allowUserCancel
            self.businessAppointmentSettings = businessAppointmentSettings
            self.supportSellerLevelWrites = supportSellerLevelWrites
        }
    }
}

extension Square.BusinessBookingProfile.CustomerTimezoneChoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS_LOCATION_TIMEZONE": .businessLocationTimezone
            case "CUSTOMER_CHOICE": .customerChoice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessLocationTimezone: "BUSINESS_LOCATION_TIMEZONE"
        case .customerChoice: "CUSTOMER_CHOICE"
        case .other(let value): value
        }
    }
}

extension Square.BusinessBookingProfile.BookingPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPT_ALL": .acceptAll
            case "REQUIRES_ACCEPTANCE": .requiresAcceptance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acceptAll: "ACCEPT_ALL"
        case .requiresAcceptance: "REQUIRES_ACCEPTANCE"
        case .other(let value): value
        }
    }
}

extension Square.BusinessBookingProfile {
    public enum CustomerTimezoneChoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessLocationTimezone
        case customerChoice
        case other(String)
    }
}

extension Square.BusinessBookingProfile {
    public enum BookingPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acceptAll
        case requiresAcceptance
        case other(String)
    }
}

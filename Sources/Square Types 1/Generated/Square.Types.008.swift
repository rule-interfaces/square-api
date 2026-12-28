public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Booking: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var version: Int64?
        public var status: Square.Booking.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locationId: String?
        public var customerId: String?
        public var customerNote: String?
        public var sellerNote: String?
        public var appointmentSegments: [Square.AppointmentSegment]?
        public var transitionTimeMinutes: Int64?
        public var allDay: Bool?
        public var locationType: Square.Booking.LocationType?
        public var creatorDetails: Square.BookingCreatorDetails?
        public var source: Square.Booking.Source?
        public var address: Square.Address?

        public init(
            id: String? = nil,
            version: Int64? = nil,
            status: Square.Booking.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locationId: String? = nil,
            customerId: String? = nil,
            customerNote: String? = nil,
            sellerNote: String? = nil,
            appointmentSegments: [Square.AppointmentSegment]? = nil,
            transitionTimeMinutes: Int64? = nil,
            allDay: Bool? = nil,
            locationType: Square.Booking.LocationType? = nil,
            creatorDetails: Square.BookingCreatorDetails? = nil,
            source: Square.Booking.Source? = nil,
            address: Square.Address? = nil
        ) {
            self.id = id
            self.version = version
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.startAt = startAt
            self.locationId = locationId
            self.customerId = customerId
            self.customerNote = customerNote
            self.sellerNote = sellerNote
            self.appointmentSegments = appointmentSegments
            self.transitionTimeMinutes = transitionTimeMinutes
            self.allDay = allDay
            self.locationType = locationType
            self.creatorDetails = creatorDetails
            self.source = source
            self.address = address
        }
    }
}

extension Square.Booking.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "CANCELLED_BY_CUSTOMER": .cancelledByCustomer
            case "CANCELLED_BY_SELLER": .cancelledBySeller
            case "DECLINED": .declined
            case "ACCEPTED": .accepted
            case "NO_SHOW": .noShow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .cancelledByCustomer: "CANCELLED_BY_CUSTOMER"
        case .cancelledBySeller: "CANCELLED_BY_SELLER"
        case .declined: "DECLINED"
        case .accepted: "ACCEPTED"
        case .noShow: "NO_SHOW"
        case .other(let value): value
        }
    }
}

extension Square.Booking.LocationType {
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

extension Square.Booking.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIRST_PARTY_MERCHANT": .firstPartyMerchant
            case "FIRST_PARTY_BUYER": .firstPartyBuyer
            case "THIRD_PARTY_BUYER": .thirdPartyBuyer
            case "API": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstPartyMerchant: "FIRST_PARTY_MERCHANT"
        case .firstPartyBuyer: "FIRST_PARTY_BUYER"
        case .thirdPartyBuyer: "THIRD_PARTY_BUYER"
        case .api: "API"
        case .other(let value): value
        }
    }
}

extension Square.Booking {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case cancelledByCustomer
        case cancelledBySeller
        case declined
        case accepted
        case noShow
        case other(String)
    }
}

extension Square.Booking {
    public enum LocationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessLocation
        case customerLocation
        case phone
        case other(String)
    }
}

extension Square.Booking {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstPartyMerchant
        case firstPartyBuyer
        case thirdPartyBuyer
        case api
        case other(String)
    }
}

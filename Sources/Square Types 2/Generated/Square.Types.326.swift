public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentDeliveryDetails: Hashable, Sendable, JSON.Coded {
        public var recipient: Square.FulfillmentRecipient?
        public var scheduleType: Square.FulfillmentDeliveryDetails.ScheduleType?
        public var placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var prepTimeDuration: String?
        public var deliveryWindowDuration: String?
        public var note: String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inProgressAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rejectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var readyAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cancelReason: String?
        public var courierPickupAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var courierPickupWindowDuration: String?
        public var isNoContactDelivery: Bool?
        public var dropoffNotes: String?
        public var courierProviderName: String?
        public var courierSupportPhoneNumber: String?
        public var squareDeliveryId: String?
        public var externalDeliveryId: String?
        public var managedDelivery: Bool?

        @inline(never)
        public init(
            recipient: Square.FulfillmentRecipient? = nil,
            scheduleType: Square.FulfillmentDeliveryDetails.ScheduleType? = nil,
            placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            prepTimeDuration: String? = nil,
            deliveryWindowDuration: String? = nil,
            note: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inProgressAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rejectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            readyAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cancelReason: String? = nil,
            courierPickupAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            courierPickupWindowDuration: String? = nil,
            isNoContactDelivery: Bool? = nil,
            dropoffNotes: String? = nil,
            courierProviderName: String? = nil,
            courierSupportPhoneNumber: String? = nil,
            squareDeliveryId: String? = nil,
            externalDeliveryId: String? = nil,
            managedDelivery: Bool? = nil
        ) {
            self.recipient = recipient
            self.scheduleType = scheduleType
            self.placedAt = placedAt
            self.deliverAt = deliverAt
            self.prepTimeDuration = prepTimeDuration
            self.deliveryWindowDuration = deliveryWindowDuration
            self.note = note
            self.completedAt = completedAt
            self.inProgressAt = inProgressAt
            self.rejectedAt = rejectedAt
            self.readyAt = readyAt
            self.deliveredAt = deliveredAt
            self.canceledAt = canceledAt
            self.cancelReason = cancelReason
            self.courierPickupAt = courierPickupAt
            self.courierPickupWindowDuration = courierPickupWindowDuration
            self.isNoContactDelivery = isNoContactDelivery
            self.dropoffNotes = dropoffNotes
            self.courierProviderName = courierProviderName
            self.courierSupportPhoneNumber = courierSupportPhoneNumber
            self.squareDeliveryId = squareDeliveryId
            self.externalDeliveryId = externalDeliveryId
            self.managedDelivery = managedDelivery
        }
    }
}

extension Square.FulfillmentDeliveryDetails.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "ASAP": .asap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .asap: "ASAP"
        case .other(let value): value
        }
    }
}

extension Square.FulfillmentDeliveryDetails {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case asap
        case other(String)
    }
}

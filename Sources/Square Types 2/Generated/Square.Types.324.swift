public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentPickupDetails: Hashable, Sendable, JSON.Coded {
        public var recipient: Square.FulfillmentRecipient?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var autoCompleteDuration: String?
        public var scheduleType: Square.FulfillmentPickupDetails.ScheduleType?
        public var pickupAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pickupWindowDuration: String?
        public var prepTimeDuration: String?
        public var note: String?
        public var placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rejectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var readyAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pickedUpAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cancelReason: String?
        public var isCurbsidePickup: Bool?
        public var curbsidePickupDetails: Square.FulfillmentPickupDetailsCurbsidePickupDetails?

        @inline(never)
        public init(
            recipient: Square.FulfillmentRecipient? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            autoCompleteDuration: String? = nil,
            scheduleType: Square.FulfillmentPickupDetails.ScheduleType? = nil,
            pickupAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pickupWindowDuration: String? = nil,
            prepTimeDuration: String? = nil,
            note: String? = nil,
            placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rejectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            readyAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pickedUpAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cancelReason: String? = nil,
            isCurbsidePickup: Bool? = nil,
            curbsidePickupDetails: Square.FulfillmentPickupDetailsCurbsidePickupDetails? = nil
        ) {
            self.recipient = recipient
            self.expiresAt = expiresAt
            self.autoCompleteDuration = autoCompleteDuration
            self.scheduleType = scheduleType
            self.pickupAt = pickupAt
            self.pickupWindowDuration = pickupWindowDuration
            self.prepTimeDuration = prepTimeDuration
            self.note = note
            self.placedAt = placedAt
            self.acceptedAt = acceptedAt
            self.rejectedAt = rejectedAt
            self.readyAt = readyAt
            self.expiredAt = expiredAt
            self.pickedUpAt = pickedUpAt
            self.canceledAt = canceledAt
            self.cancelReason = cancelReason
            self.isCurbsidePickup = isCurbsidePickup
            self.curbsidePickupDetails = curbsidePickupDetails
        }
    }
}

extension Square.FulfillmentPickupDetails.ScheduleType {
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

extension Square.FulfillmentPickupDetails {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case asap
        case other(String)
    }
}

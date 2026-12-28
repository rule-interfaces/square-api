public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentShipmentDetails: Hashable, Sendable, JSON.Coded {
        public var recipient: Square.FulfillmentRecipient?
        public var carrier: String?
        public var shippingNote: String?
        public var shippingType: String?
        public var trackingNumber: String?
        public var trackingUrl: String?
        public var placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inProgressAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var packagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expectedShippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cancelReason: String?
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var failureReason: String?

        public init(
            recipient: Square.FulfillmentRecipient? = nil,
            carrier: String? = nil,
            shippingNote: String? = nil,
            shippingType: String? = nil,
            trackingNumber: String? = nil,
            trackingUrl: String? = nil,
            placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inProgressAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            packagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expectedShippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cancelReason: String? = nil,
            failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil
        ) {
            self.recipient = recipient
            self.carrier = carrier
            self.shippingNote = shippingNote
            self.shippingType = shippingType
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
            self.placedAt = placedAt
            self.inProgressAt = inProgressAt
            self.packagedAt = packagedAt
            self.expectedShippedAt = expectedShippedAt
            self.shippedAt = shippedAt
            self.canceledAt = canceledAt
            self.cancelReason = cancelReason
            self.failedAt = failedAt
            self.failureReason = failureReason
        }
    }
}

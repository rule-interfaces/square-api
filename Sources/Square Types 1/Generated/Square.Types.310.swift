public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentPickupDetailsCurbsidePickupDetails: Hashable, Sendable, JSON.Coded {
        public var curbsideDetails: String?
        public var buyerArrivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(curbsideDetails: String? = nil, buyerArrivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.curbsideDetails = curbsideDetails
            self.buyerArrivedAt = buyerArrivedAt
        }
    }
}

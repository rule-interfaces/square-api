public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var merchantId: String?
        public var locationId: String?
        public var type: String?
        public var eventId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: Square.EventData?

        public init(
            merchantId: String? = nil,
            locationId: String? = nil,
            type: String? = nil,
            eventId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            data: Square.EventData? = nil
        ) {
            self.merchantId = merchantId
            self.locationId = locationId
            self.type = type
            self.eventId = eventId
            self.createdAt = createdAt
            self.data = data
        }
    }
}

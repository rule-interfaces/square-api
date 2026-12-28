public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Availability: Hashable, Sendable, JSON.Coded {
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locationId: String?
        public var appointmentSegments: [Square.AppointmentSegment]?

        public init(startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, locationId: String? = nil, appointmentSegments: [Square.AppointmentSegment]? = nil) {
            self.startAt = startAt
            self.locationId = locationId
            self.appointmentSegments = appointmentSegments
        }
    }
}

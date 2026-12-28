public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAvailabilityFilter: Hashable, Sendable, JSON.Coded {
        public var startAtRange: Square.TimeRange
        public var locationId: String?
        public var segmentFilters: [Square.SegmentFilter]?
        public var bookingId: String?

        public init(startAtRange: Square.TimeRange, locationId: String? = nil, segmentFilters: [Square.SegmentFilter]? = nil, bookingId: String? = nil) {
            self.startAtRange = startAtRange
            self.locationId = locationId
            self.segmentFilters = segmentFilters
            self.bookingId = bookingId
        }
    }
}

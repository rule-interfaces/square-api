public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomerSegmentsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var segments: [Square.CustomerSegment]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, segments: [Square.CustomerSegment]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.segments = segments
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveCustomerSegmentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var segment: Square.CustomerSegment?

        public init(errors: [Square.Error]? = nil, segment: Square.CustomerSegment? = nil) {
            self.errors = errors
            self.segment = segment
        }
    }
}

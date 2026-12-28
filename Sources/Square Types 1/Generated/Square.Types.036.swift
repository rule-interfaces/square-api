public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BreakType: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var breakName: String
        public var expectedDuration: String
        public var isPaid: Bool
        public var id: String?
        public var version: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            locationId: String,
            breakName: String,
            expectedDuration: String,
            isPaid: Bool,
            id: String? = nil,
            version: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.locationId = locationId
            self.breakName = breakName
            self.expectedDuration = expectedDuration
            self.isPaid = isPaid
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

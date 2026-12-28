public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Break: Hashable, Sendable, JSON.Coded {
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var breakTypeId: String
        public var name: String
        public var expectedDuration: String
        public var isPaid: Bool
        public var id: String?
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            breakTypeId: String,
            name: String,
            expectedDuration: String,
            isPaid: Bool,
            id: String? = nil,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.startAt = startAt
            self.breakTypeId = breakTypeId
            self.name = name
            self.expectedDuration = expectedDuration
            self.isPaid = isPaid
            self.id = id
            self.endAt = endAt
        }
    }
}

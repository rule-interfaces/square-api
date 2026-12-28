public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentInStoreDetails: Hashable, Sendable, JSON.Coded {
        public var note: String?
        public var recipient: Square.FulfillmentRecipient?
        public var placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inProgressAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var preparedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            note: String? = nil,
            recipient: Square.FulfillmentRecipient? = nil,
            placedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inProgressAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            preparedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.note = note
            self.recipient = recipient
            self.placedAt = placedAt
            self.completedAt = completedAt
            self.inProgressAt = inProgressAt
            self.preparedAt = preparedAt
            self.canceledAt = canceledAt
        }
    }
}

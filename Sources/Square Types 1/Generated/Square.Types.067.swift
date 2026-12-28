public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTransferOrderData: Hashable, Sendable, JSON.Coded {
        public var sourceLocationId: String
        public var destinationLocationId: String
        public var expectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?
        public var trackingNumber: String?
        public var createdByTeamMemberId: String?
        public var lineItems: [Square.CreateTransferOrderLineData]?

        public init(
            sourceLocationId: String,
            destinationLocationId: String,
            expectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil,
            trackingNumber: String? = nil,
            createdByTeamMemberId: String? = nil,
            lineItems: [Square.CreateTransferOrderLineData]? = nil
        ) {
            self.sourceLocationId = sourceLocationId
            self.destinationLocationId = destinationLocationId
            self.expectedAt = expectedAt
            self.notes = notes
            self.trackingNumber = trackingNumber
            self.createdByTeamMemberId = createdByTeamMemberId
            self.lineItems = lineItems
        }
    }
}

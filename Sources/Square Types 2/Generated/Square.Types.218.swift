public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTransferOrderData: Hashable, Sendable, JSON.Coded {
        public var sourceLocationId: String?
        public var destinationLocationId: String?
        public var expectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?
        public var trackingNumber: String?
        public var lineItems: [Square.UpdateTransferOrderLineData]?

        public init(
            sourceLocationId: String? = nil,
            destinationLocationId: String? = nil,
            expectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil,
            trackingNumber: String? = nil,
            lineItems: [Square.UpdateTransferOrderLineData]? = nil
        ) {
            self.sourceLocationId = sourceLocationId
            self.destinationLocationId = destinationLocationId
            self.expectedAt = expectedAt
            self.notes = notes
            self.trackingNumber = trackingNumber
            self.lineItems = lineItems
        }
    }
}

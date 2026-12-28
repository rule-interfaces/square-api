public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferOrder: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var sourceLocationId: String?
        public var destinationLocationId: String?
        public var status: Square.TransferOrder.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?
        public var trackingNumber: String?
        public var createdByTeamMemberId: String?
        public var lineItems: [Square.TransferOrderLine]?
        public var version: Int64?

        public init(
            id: String? = nil,
            sourceLocationId: String? = nil,
            destinationLocationId: String? = nil,
            status: Square.TransferOrder.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil,
            trackingNumber: String? = nil,
            createdByTeamMemberId: String? = nil,
            lineItems: [Square.TransferOrderLine]? = nil,
            version: Int64? = nil
        ) {
            self.id = id
            self.sourceLocationId = sourceLocationId
            self.destinationLocationId = destinationLocationId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expectedAt = expectedAt
            self.completedAt = completedAt
            self.notes = notes
            self.trackingNumber = trackingNumber
            self.createdByTeamMemberId = createdByTeamMemberId
            self.lineItems = lineItems
            self.version = version
        }
    }
}

extension Square.TransferOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "STARTED": .started
            case "PARTIALLY_RECEIVED": .partiallyReceived
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .started: "STARTED"
        case .partiallyReceived: "PARTIALLY_RECEIVED"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension Square.TransferOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case started
        case partiallyReceived
        case completed
        case canceled
        case other(String)
    }
}

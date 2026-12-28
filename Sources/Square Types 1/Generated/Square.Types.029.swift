public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryAdjustmentReason: Hashable, Sendable, JSON.Coded {
        public var id: Square.InventoryAdjustmentReasonId
        public var name: String?
        public var direction: Square.InventoryAdjustmentReason.Direction?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isDeleted: Bool?

        public init(
            id: Square.InventoryAdjustmentReasonId,
            name: String? = nil,
            direction: Square.InventoryAdjustmentReason.Direction? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isDeleted: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.direction = direction
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isDeleted = isDeleted
        }
    }
}

extension Square.InventoryAdjustmentReason.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCREASE": .increase
            case "DECREASE": .decrease
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .increase: "INCREASE"
        case .decrease: "DECREASE"
        case .other(let value): value
        }
    }
}

extension Square.InventoryAdjustmentReason {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case increase
        case decrease
        case other(String)
    }
}

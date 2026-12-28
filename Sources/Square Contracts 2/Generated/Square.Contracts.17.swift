public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts2.Inventory.Changes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchCreate: BatchCreate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Inventory.Changes.BatchCreate.Request.Create) async throws(Square.Failure) -> Square.BatchChangeInventoryResponse
        }
    }
}

extension SquareContracts2.Inventory.Changes.BatchCreate: HTTP.Interface {}

extension SquareContracts2.Inventory.Changes.BatchCreate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/inventory/changes/batch-create"
        HTTP.Body.json(SquareContracts2.Inventory.Changes.BatchCreate.Request.Create.self)
    }
}

extension SquareContracts2.Inventory.Changes.BatchCreate {
    public enum Request {}
}

extension SquareContracts2.Inventory.Changes.BatchCreate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var changes: [Square.InventoryChange]?
        public var ignoreUnchangedCounts: Bool?

        public init(idempotencyKey: String, changes: [Square.InventoryChange]? = nil, ignoreUnchangedCounts: Bool? = nil) {
            self.idempotencyKey = idempotencyKey
            self.changes = changes
            self.ignoreUnchangedCounts = ignoreUnchangedCounts
        }
    }
}

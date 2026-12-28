public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateItemModifierLists: UpdateItemModifierLists.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.UpdateItemModifierLists.Request.Create) async throws(Square.Failure) -> Square.UpdateItemModifierListsResponse
        }
    }
}

extension SquareContracts1.Catalog.UpdateItemModifierLists: HTTP.Interface {}

extension SquareContracts1.Catalog.UpdateItemModifierLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/update-item-modifier-lists"
        HTTP.Body.json(SquareContracts1.Catalog.UpdateItemModifierLists.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.UpdateItemModifierLists {
    public enum Request {}
}

extension SquareContracts1.Catalog.UpdateItemModifierLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var itemIds: [String]
        public var modifierListsToEnable: [String]?
        public var modifierListsToDisable: [String]?

        public init(itemIds: [String], modifierListsToEnable: [String]? = nil, modifierListsToDisable: [String]? = nil) {
            self.itemIds = itemIds
            self.modifierListsToEnable = modifierListsToEnable
            self.modifierListsToDisable = modifierListsToDisable
        }
    }
}

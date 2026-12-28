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
    public struct UpdateItemTaxes: UpdateItemTaxes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.UpdateItemTaxes.Request.Create) async throws(Square.Failure) -> Square.UpdateItemTaxesResponse
        }
    }
}

extension SquareContracts1.Catalog.UpdateItemTaxes: HTTP.Interface {}

extension SquareContracts1.Catalog.UpdateItemTaxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/update-item-taxes"
        HTTP.Body.json(SquareContracts1.Catalog.UpdateItemTaxes.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.UpdateItemTaxes {
    public enum Request {}
}

extension SquareContracts1.Catalog.UpdateItemTaxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var itemIds: [String]
        public var taxesToEnable: [String]?
        public var taxesToDisable: [String]?

        public init(itemIds: [String], taxesToEnable: [String]? = nil, taxesToDisable: [String]? = nil) {
            self.itemIds = itemIds
            self.taxesToEnable = taxesToEnable
            self.taxesToDisable = taxesToDisable
        }
    }
}

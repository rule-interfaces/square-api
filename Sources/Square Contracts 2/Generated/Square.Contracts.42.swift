public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts2.Locations.CustomAttributes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkUpsert: BulkUpsert.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Locations.CustomAttributes.BulkUpsert.Request.Create) async throws(Square.Failure) -> Square.BulkUpsertLocationCustomAttributesResponse
        }
    }
}

extension SquareContracts2.Locations.CustomAttributes.BulkUpsert: HTTP.Interface {}

extension SquareContracts2.Locations.CustomAttributes.BulkUpsert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/locations/custom-attributes/bulk-upsert"
        HTTP.Body.json(SquareContracts2.Locations.CustomAttributes.BulkUpsert.Request.Create.self)
    }
}

extension SquareContracts2.Locations.CustomAttributes.BulkUpsert {
    public enum Request {}
}

extension SquareContracts2.Locations.CustomAttributes.BulkUpsert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BulkUpsertLocationCustomAttributesRequestLocationCustomAttributeUpsertRequest]

        public init(values: [String: Square.BulkUpsertLocationCustomAttributesRequestLocationCustomAttributeUpsertRequest]) {
            self.values = values
        }
    }
}

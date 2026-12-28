public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts2.Locations.CustomAttributes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts2.Locations.CustomAttributes.BulkDelete.Request.Create) async throws(Square.Failure) -> Square.BulkDeleteLocationCustomAttributesResponse
        }
    }
}

extension SquareContracts2.Locations.CustomAttributes.BulkDelete: HTTP.Interface {}

extension SquareContracts2.Locations.CustomAttributes.BulkDelete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/locations/custom-attributes/bulk-delete"
        HTTP.Body.json(SquareContracts2.Locations.CustomAttributes.BulkDelete.Request.Create.self)
    }
}

extension SquareContracts2.Locations.CustomAttributes.BulkDelete {
    public enum Request {}
}

extension SquareContracts2.Locations.CustomAttributes.BulkDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var values: [String: Square.BulkDeleteLocationCustomAttributesRequestLocationCustomAttributeDeleteRequest]

        public init(values: [String: Square.BulkDeleteLocationCustomAttributesRequestLocationCustomAttributeDeleteRequest]) {
            self.values = values
        }
    }
}

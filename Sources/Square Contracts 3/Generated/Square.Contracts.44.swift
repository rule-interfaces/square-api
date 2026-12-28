public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.Vendors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: SquareContracts3.Vendors.Create.RequestValues.CallAsFunction) async throws(Square.Failure) -> Square.CreateVendorResponse
        }
    }
}

extension SquareContracts3.Vendors.Create: HTTP.Interface {}

extension SquareContracts3.Vendors.Create.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vendors/create"
        HTTP.Body.json(SquareContracts3.Vendors.Create.RequestValues.CallAsFunction.self)
    }
}

extension SquareContracts3.Vendors.Create {
    public enum RequestValues {}
}

extension SquareContracts3.Vendors.Create.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var vendor: Square.Vendor?

        public init(idempotencyKey: String, vendor: Square.Vendor? = nil) {
            self.idempotencyKey = idempotencyKey
            self.vendor = vendor
        }
    }
}

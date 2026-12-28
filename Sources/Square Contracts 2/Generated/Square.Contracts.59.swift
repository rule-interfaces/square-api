public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchants: Merchants.Interface, Sendable {
        public protocol Interface {
            var customAttributeDefinitions: SquareContracts2.Merchants.CustomAttributeDefinitions { get }
            var customAttributes: SquareContracts2.Merchants.CustomAttributes { get }
            func list(_ query: SquareContracts2.Merchants.Request.ListQuery) async throws(Square.Failure) -> Square.ListMerchantsResponse
            func get(merchantId: String) async throws(Square.Failure) -> Square.RetrieveMerchantResponse
        }
    }
}

extension SquareContracts2.Merchants: HTTP.Interface {}

extension SquareContracts2.Merchants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/merchants"
        HTTP.Query.form(SquareContracts2.Merchants.Request.ListQuery.self)
    }
}

extension SquareContracts2.Merchants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/merchants/custom-attribute-definitions")
        "v2/merchants"
        \.merchantId
    }
}

extension SquareContracts2.Merchants {
    public enum Request {}
}

extension SquareContracts2.Merchants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: Int64?

        public init(cursor: Int64? = nil) {
            self.cursor = cursor
        }
    }
}

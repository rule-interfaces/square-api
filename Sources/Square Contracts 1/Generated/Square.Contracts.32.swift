public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: SquareContracts1.Catalog.List.RequestValues.CallAsFunctionQuery) async throws(Square.Failure) -> Square.ListCatalogResponse
        }
    }
}

extension SquareContracts1.Catalog.List: HTTP.Interface {}

extension SquareContracts1.Catalog.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/catalog/list"
        HTTP.Query.form(SquareContracts1.Catalog.List.RequestValues.CallAsFunctionQuery.self)
    }
}

extension SquareContracts1.Catalog.List {
    public enum RequestValues {}
}

extension SquareContracts1.Catalog.List.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var types: String?
        public var catalogVersion: Int64?

        public init(cursor: String? = nil, types: String? = nil, catalogVersion: Int64? = nil) {
            self.cursor = cursor
            self.types = types
            self.catalogVersion = catalogVersion
        }
    }
}

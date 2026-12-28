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

extension SquareContracts1.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts1.Events.Types.Request.ListQuery) async throws(Square.Failure) -> Square.ListEventTypesResponse
        }
    }
}

extension SquareContracts1.Events.Types: HTTP.Interface {}

extension SquareContracts1.Events.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/events/types"
        HTTP.Query.form(SquareContracts1.Events.Types.Request.ListQuery.self)
    }
}

extension SquareContracts1.Events.Types {
    public enum Request {}
}

extension SquareContracts1.Events.Types.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var apiVersion: String?

        public init(apiVersion: String? = nil) {
            self.apiVersion = apiVersion
        }
    }
}

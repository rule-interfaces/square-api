public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts2.Labor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WorkweekConfigs: WorkweekConfigs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts2.Labor.WorkweekConfigs.Request.ListQuery) async throws(Square.Failure) -> Square.ListWorkweekConfigsResponse
            func update(id: String, _ request: SquareContracts2.Labor.WorkweekConfigs.Request.Update) async throws(Square.Failure) -> Square.UpdateWorkweekConfigResponse
        }
    }
}

extension SquareContracts2.Labor.WorkweekConfigs: HTTP.Interface {}

extension SquareContracts2.Labor.WorkweekConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/labor/workweek-configs"
        HTTP.Query.form(SquareContracts2.Labor.WorkweekConfigs.Request.ListQuery.self)
    }
}

extension SquareContracts2.Labor.WorkweekConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/labor/workweek-configs"
        \.id
        HTTP.Body.json(SquareContracts2.Labor.WorkweekConfigs.Request.Update.self)
    }
}

extension SquareContracts2.Labor.WorkweekConfigs {
    public enum Request {}
}

extension SquareContracts2.Labor.WorkweekConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension SquareContracts2.Labor.WorkweekConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var workweekConfig: Square.WorkweekConfig

        public init(workweekConfig: Square.WorkweekConfig) {
            self.workweekConfig = workweekConfig
        }
    }
}

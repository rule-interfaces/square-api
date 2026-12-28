public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts3.TeamMembers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WageSetting: WageSetting.Interface, Sendable {
        public protocol Interface {
            func get(teamMemberId: String) async throws(Square.Failure) -> Square.RetrieveWageSettingResponse
            func replace(teamMemberId: String, _ request: SquareContracts3.TeamMembers.WageSetting.Request.Replace) async throws(Square.Failure) -> Square.UpdateWageSettingResponse
        }
    }
}

extension SquareContracts3.TeamMembers.WageSetting: HTTP.Interface {}

extension SquareContracts3.TeamMembers.WageSetting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/team-members/jobs/{}")
        "v2/team-members"
        \.teamMemberId
        "wage-setting"
    }
}

extension SquareContracts3.TeamMembers.WageSetting.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("v2/team-members/jobs/{}")
        "v2/team-members"
        \.teamMemberId
        "wage-setting"
        HTTP.Body.json(SquareContracts3.TeamMembers.WageSetting.Request.Replace.self)
    }
}

extension SquareContracts3.TeamMembers.WageSetting {
    public enum Request {}
}

extension SquareContracts3.TeamMembers.WageSetting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var wageSetting: Square.WageSetting

        public init(wageSetting: Square.WageSetting) {
            self.wageSetting = wageSetting
        }
    }
}

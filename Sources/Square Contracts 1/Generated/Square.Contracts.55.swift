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
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Disputes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evidence: Evidence.Interface, Sendable {
        public protocol Interface {
            func list(disputeId: String, _ query: SquareContracts1.Disputes.Evidence.Request.ListQuery) async throws(Square.Failure) -> Square.ListDisputeEvidenceResponse
            func get(disputeId: String, evidenceId: String) async throws(Square.Failure) -> Square.RetrieveDisputeEvidenceResponse
            func delete(disputeId: String, evidenceId: String) async throws(Square.Failure) -> Square.DeleteDisputeEvidenceResponse
        }
    }
}

extension SquareContracts1.Disputes.Evidence: HTTP.Interface {}

extension SquareContracts1.Disputes.Evidence.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/disputes"
        \.disputeId
        "evidence"
        HTTP.Query.form(SquareContracts1.Disputes.Evidence.Request.ListQuery.self)
    }
}

extension SquareContracts1.Disputes.Evidence.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/disputes"
        \.disputeId
        "evidence"
        \.evidenceId
    }
}

extension SquareContracts1.Disputes.Evidence.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/disputes"
        \.disputeId
        "evidence"
        \.evidenceId
    }
}

extension SquareContracts1.Disputes.Evidence {
    public enum Request {}
}

extension SquareContracts1.Disputes.Evidence.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

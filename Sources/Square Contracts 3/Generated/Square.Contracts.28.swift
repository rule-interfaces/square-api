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

extension SquareContracts3.TeamMembers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts3.TeamMembers.Jobs.Request.ListQuery) async throws(Square.Failure) -> Square.ListJobsResponse
            func create(_ request: SquareContracts3.TeamMembers.Jobs.Request.Create) async throws(Square.Failure) -> Square.CreateJobResponse
            func get(jobId: String) async throws(Square.Failure) -> Square.RetrieveJobResponse
            func update(jobId: String, _ request: SquareContracts3.TeamMembers.Jobs.Request.Update) async throws(Square.Failure) -> Square.UpdateJobResponse
        }
    }
}

extension SquareContracts3.TeamMembers.Jobs: HTTP.Interface {}

extension SquareContracts3.TeamMembers.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/team-members/jobs"
        HTTP.Query.form(SquareContracts3.TeamMembers.Jobs.Request.ListQuery.self)
    }
}

extension SquareContracts3.TeamMembers.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/team-members/jobs"
        HTTP.Body.json(SquareContracts3.TeamMembers.Jobs.Request.Create.self)
    }
}

extension SquareContracts3.TeamMembers.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/team-members/jobs"
        \.jobId
    }
}

extension SquareContracts3.TeamMembers.Jobs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/team-members/jobs"
        \.jobId
        HTTP.Body.json(SquareContracts3.TeamMembers.Jobs.Request.Update.self)
    }
}

extension SquareContracts3.TeamMembers.Jobs {
    public enum Request {}
}

extension SquareContracts3.TeamMembers.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension SquareContracts3.TeamMembers.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var job: Square.Job
        public var idempotencyKey: String

        public init(job: Square.Job, idempotencyKey: String) {
            self.job = job
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts3.TeamMembers.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var job: Square.Job

        public init(job: Square.Job) {
            self.job = job
        }
    }
}

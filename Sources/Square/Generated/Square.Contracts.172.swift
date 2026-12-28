import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.TeamMembers {
    public struct Jobs: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.TeamMembers {
    public var jobs: Square.Path.TeamMembers.Jobs { .init(contract: contract) }
}

extension Square.Path.TeamMembers.Jobs {
    public func list(cursor: String? = nil) async throws(Square.Failure) -> Square.ListJobsResponse {
        try await self.contract.teamMembers.jobs.list(SquareContracts3.TeamMembers.Jobs.Request.ListQuery(cursor: cursor))
    }

    public func create(job: Square.Job, idempotencyKey: String) async throws(Square.Failure) -> Square.CreateJobResponse {
        try await self.contract.teamMembers.jobs.create(SquareContracts3.TeamMembers.Jobs.Request.Create(job: job, idempotencyKey: idempotencyKey))
    }
}

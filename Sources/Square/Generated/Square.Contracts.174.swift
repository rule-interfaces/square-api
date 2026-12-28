import Square_Contracts_3
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.TeamMembers {
    public struct Job: Sendable {
        package let contract: SquareContracts.API
        package let jobId: String
    }
}

extension Square.Path.TeamMembers {
    public func job(_ jobId: String) -> Square.Path.TeamMembers.Job { .init(contract: contract, jobId: jobId) }
}

extension Square.Path.TeamMembers.Job {
    public func get() async throws(Square.Failure) -> Square.RetrieveJobResponse { try await self.contract.teamMembers.jobs.get(jobId: self.jobId) }

    public func update(job: Square.Job) async throws(Square.Failure) -> Square.UpdateJobResponse {
        try await self.contract.teamMembers.jobs.update(jobId: self.jobId, SquareContracts3.TeamMembers.Jobs.Request.Update(job: job))
    }
}

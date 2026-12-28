import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Dispute {
    public struct EvidenceStep: Sendable {
        package let contract: SquareContracts.API
        package let disputeId: String
        package let evidenceId: String
    }
}

extension Square.Path.Dispute {
    public func evidence(_ evidenceId: String) -> Square.Path.Dispute.EvidenceStep { .init(contract: contract, disputeId: disputeId, evidenceId: evidenceId) }
}

extension Square.Path.Dispute.EvidenceStep {
    public func get() async throws(Square.Failure) -> Square.RetrieveDisputeEvidenceResponse { try await self.contract.disputes.evidence.get(disputeId: self.disputeId, evidenceId: self.evidenceId) }

    public func delete() async throws(Square.Failure) -> Square.DeleteDisputeEvidenceResponse {
        try await self.contract.disputes.evidence.delete(disputeId: self.disputeId, evidenceId: self.evidenceId)
    }
}

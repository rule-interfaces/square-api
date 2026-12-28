import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Dispute {
    public struct Evidence: Sendable {
        package let contract: SquareContracts.API
        package let disputeId: String
    }
}

extension Square.Path.Dispute {
    public var evidence: Square.Path.Dispute.Evidence { .init(contract: contract, disputeId: disputeId) }
}

extension Square.Path.Dispute.Evidence {
    public func list(cursor: String? = nil) async throws(Square.Failure) -> Square.ListDisputeEvidenceResponse {
        try await self.contract.disputes.evidence.list(disputeId: self.disputeId, SquareContracts1.Disputes.Evidence.Request.ListQuery(cursor: cursor))
    }
}

public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Dispute: Sendable {
        package let contract: SquareContracts.API
        package let disputeId: String
    }
}

extension Square.Path {
    public func dispute(_ disputeId: String) -> Square.Path.Dispute { .init(contract: contract, disputeId: disputeId) }
}

extension Square.Path.Dispute {
    public func get() async throws(Square.Failure) -> Square.RetrieveDisputeResponse { try await self.contract.disputes.get(disputeId: self.disputeId) }

    public func accept() async throws(Square.Failure) -> Square.AcceptDisputeResponse { try await self.contract.disputes.accept(disputeId: self.disputeId) }

    public func evidenceFiles(
        imageFile: HTTP.Body.Multipart.File? = nil,
        request: Square.Encoded<Square.CreateDisputeEvidenceFileRequest>? = nil
    ) async throws(Square.Failure) -> Square.CreateDisputeEvidenceFileResponse {
        try await self.contract.disputes.evidenceFiles(disputeId: self.disputeId, SquareContracts1.Disputes.Request.EvidenceFiles(imageFile: imageFile, request: request))
    }

    public func evidenceText(
        idempotencyKey: String,
        evidenceText: String,
        evidenceType: SquareContracts1.Disputes.Request.EvidenceText.EvidenceType? = nil
    ) async throws(Square.Failure) -> Square.CreateDisputeEvidenceTextResponse {
        try await self.contract.disputes.evidenceText(
            disputeId: self.disputeId,
            SquareContracts1.Disputes.Request.EvidenceText(idempotencyKey: idempotencyKey, evidenceText: evidenceText, evidenceType: evidenceType)
        )
    }

    public func submitEvidence() async throws(Square.Failure) -> Square.SubmitEvidenceResponse { try await self.contract.disputes.submitEvidence(disputeId: self.disputeId) }
}

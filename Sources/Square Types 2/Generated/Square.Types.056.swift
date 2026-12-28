public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDisputeEvidenceTextResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var evidence: Square.DisputeEvidence?

        public init(errors: [Square.Error]? = nil, evidence: Square.DisputeEvidence? = nil) {
            self.errors = errors
            self.evidence = evidence
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitEvidenceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var dispute: Square.Dispute?

        public init(errors: [Square.Error]? = nil, dispute: Square.Dispute? = nil) {
            self.errors = errors
            self.dispute = dispute
        }
    }
}

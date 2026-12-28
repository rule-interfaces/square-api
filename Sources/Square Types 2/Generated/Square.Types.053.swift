public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDisputeEvidenceResponse: Hashable, Sendable, JSON.Coded {
        public var evidence: [Square.DisputeEvidence]?
        public var errors: [Square.Error]?
        public var cursor: String?

        public init(evidence: [Square.DisputeEvidence]? = nil, errors: [Square.Error]? = nil, cursor: String? = nil) {
            self.evidence = evidence
            self.errors = errors
            self.cursor = cursor
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveDisputeEvidenceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var evidence: Square.DisputeEvidence?

        public init(errors: [Square.Error]? = nil, evidence: Square.DisputeEvidence? = nil) {
            self.errors = errors
            self.evidence = evidence
        }
    }
}

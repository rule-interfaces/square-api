public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEvidenceFile: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        public var filetype: String?

        public init(filename: String? = nil, filetype: String? = nil) {
            self.filename = filename
            self.filetype = filetype
        }
    }
}

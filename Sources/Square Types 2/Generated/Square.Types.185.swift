public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListJobsResponse: Hashable, Sendable, JSON.Coded {
        public var jobs: [Square.Job]?
        public var cursor: String?
        public var errors: [Square.Error]?

        public init(jobs: [Square.Job]? = nil, cursor: String? = nil, errors: [Square.Error]? = nil) {
            self.jobs = jobs
            self.cursor = cursor
            self.errors = errors
        }
    }
}

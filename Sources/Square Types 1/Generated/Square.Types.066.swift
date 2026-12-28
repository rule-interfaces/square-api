public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateJobResponse: Hashable, Sendable, JSON.Coded {
        public var job: Square.Job?
        public var errors: [Square.Error]?

        public init(job: Square.Job? = nil, errors: [Square.Error]? = nil) {
            self.job = job
            self.errors = errors
        }
    }
}

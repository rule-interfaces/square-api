public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveJobResponse: Hashable, Sendable, JSON.Coded {
        public var job: Square.Job?
        public var errors: [Square.Error]?

        public init(job: Square.Job? = nil, errors: [Square.Error]? = nil) {
            self.job = job
            self.errors = errors
        }
    }
}

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateJobResponse: Hashable, Sendable, JSON.Coded {
        public var job: Square.Job?
        public var errors: [Square.Error]?

        public init(job: Square.Job? = nil, errors: [Square.Error]? = nil) {
            self.job = job
            self.errors = errors
        }
    }
}

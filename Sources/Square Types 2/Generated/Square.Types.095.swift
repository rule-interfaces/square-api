public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateWorkweekConfigResponse: Hashable, Sendable, JSON.Coded {
        public var workweekConfig: Square.WorkweekConfig?
        public var errors: [Square.Error]?

        public init(workweekConfig: Square.WorkweekConfig? = nil, errors: [Square.Error]? = nil) {
            self.workweekConfig = workweekConfig
            self.errors = errors
        }
    }
}

public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTerminalActionsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var action: [Square.TerminalAction]?
        public var cursor: String?

        public init(errors: [Square.Error]? = nil, action: [Square.TerminalAction]? = nil, cursor: String? = nil) {
            self.errors = errors
            self.action = action
            self.cursor = cursor
        }
    }
}

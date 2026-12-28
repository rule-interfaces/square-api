public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissTerminalActionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var action: Square.TerminalAction?

        @inline(never)
        public init(errors: [Square.Error]? = nil, action: Square.TerminalAction? = nil) {
            self.errors = errors
            self.action = action
        }
    }
}

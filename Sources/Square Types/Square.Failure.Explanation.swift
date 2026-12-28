import Coder_Macros
public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errors: [Square.Error]?

        public init(errors: [Square.Error]? = nil) {
            self.errors = errors
        }
    }
}

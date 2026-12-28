public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveWageSettingResponse: Hashable, Sendable, JSON.Coded {
        public var wageSetting: Square.WageSetting?
        public var errors: [Square.Error]?

        public init(wageSetting: Square.WageSetting? = nil, errors: [Square.Error]? = nil) {
            self.wageSetting = wageSetting
            self.errors = errors
        }
    }
}

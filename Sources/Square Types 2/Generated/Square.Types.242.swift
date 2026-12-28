public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardUnitDescriptionGroup: Hashable, Sendable, JSON.Coded {
        public var standardUnitDescriptions: [Square.StandardUnitDescription]?
        public var languageCode: String?

        public init(standardUnitDescriptions: [Square.StandardUnitDescription]? = nil, languageCode: String? = nil) {
            self.standardUnitDescriptions = standardUnitDescriptions
            self.languageCode = languageCode
        }
    }
}

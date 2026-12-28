public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectOptions: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var body: String
        public var options: [Square.SelectOption]
        public var selectedOption: Square.SelectOption?

        public init(title: String, body: String, options: [Square.SelectOption], selectedOption: Square.SelectOption? = nil) {
            self.title = title
            self.body = body
            self.options = options
            self.selectedOption = selectedOption
        }
    }
}

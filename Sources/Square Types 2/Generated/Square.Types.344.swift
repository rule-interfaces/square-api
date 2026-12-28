public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerCustomAttributeFilterValue: Hashable, Sendable, JSON.Coded {
        public var email: Square.CustomerTextFilter?
        public var phone: Square.CustomerTextFilter?
        public var text: Square.CustomerTextFilter?
        public var selection: Square.FilterValue?
        public var date: Square.TimeRange?
        public var number: Square.FloatNumberRange?
        public var boolean: Bool?
        public var address: Square.CustomerAddressFilter?

        public init(
            email: Square.CustomerTextFilter? = nil,
            phone: Square.CustomerTextFilter? = nil,
            text: Square.CustomerTextFilter? = nil,
            selection: Square.FilterValue? = nil,
            date: Square.TimeRange? = nil,
            number: Square.FloatNumberRange? = nil,
            boolean: Bool? = nil,
            address: Square.CustomerAddressFilter? = nil
        ) {
            self.email = email
            self.phone = phone
            self.text = text
            self.selection = selection
            self.date = date
            self.number = number
            self.boolean = boolean
            self.address = address
        }
    }
}

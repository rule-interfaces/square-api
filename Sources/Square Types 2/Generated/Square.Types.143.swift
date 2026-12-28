public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrePopulatedData: Hashable, Sendable, JSON.Coded {
        public var buyerEmail: String?
        public var buyerPhoneNumber: String?
        public var buyerAddress: Square.Address?

        public init(buyerEmail: String? = nil, buyerPhoneNumber: String? = nil, buyerAddress: Square.Address? = nil) {
            self.buyerEmail = buyerEmail
            self.buyerPhoneNumber = buyerPhoneNumber
            self.buyerAddress = buyerAddress
        }
    }
}

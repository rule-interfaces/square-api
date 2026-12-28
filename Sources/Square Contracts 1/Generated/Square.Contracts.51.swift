public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            func create(customerId: String, _ request: SquareContracts1.Customers.Cards.Request.Create) async throws(Square.Failure) -> Square.CreateCustomerCardResponse
            func delete(customerId: String, cardId: String) async throws(Square.Failure) -> Square.DeleteCustomerCardResponse
        }
    }
}

extension SquareContracts1.Customers.Cards: HTTP.Interface {}

extension SquareContracts1.Customers.Cards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/customers"
        \.customerId
        "cards"
        HTTP.Body.json(SquareContracts1.Customers.Cards.Request.Create.self)
    }
}

extension SquareContracts1.Customers.Cards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/customers"
        \.customerId
        "cards"
        \.cardId
    }
}

extension SquareContracts1.Customers.Cards {
    public enum Request {}
}

extension SquareContracts1.Customers.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cardNonce: String
        public var billingAddress: Square.Address?
        public var cardholderName: String?
        public var verificationToken: String?

        public init(cardNonce: String, billingAddress: Square.Address? = nil, cardholderName: String? = nil, verificationToken: String? = nil) {
            self.cardNonce = cardNonce
            self.billingAddress = billingAddress
            self.cardholderName = cardholderName
            self.verificationToken = verificationToken
        }
    }
}

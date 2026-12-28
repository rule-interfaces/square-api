public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts1.ApplePay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.ApplePay.Domains.Request.Create) async throws(Square.Failure) -> Square.RegisterDomainResponse
        }
    }
}

extension SquareContracts1.ApplePay.Domains: HTTP.Interface {}

extension SquareContracts1.ApplePay.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/apple-pay/domains"
        HTTP.Body.json(SquareContracts1.ApplePay.Domains.Request.Create.self)
    }
}

extension SquareContracts1.ApplePay.Domains {
    public enum Request {}
}

extension SquareContracts1.ApplePay.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domainName: String

        public init(domainName: String) {
            self.domainName = domainName
        }
    }
}

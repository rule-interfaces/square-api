public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var revoke: SquareContracts1.Oauth2.Revoke { get }
            var token: SquareContracts1.Oauth2.Token { get }
        }
    }
}

extension SquareContracts1.Oauth2: HTTP.Interface {}

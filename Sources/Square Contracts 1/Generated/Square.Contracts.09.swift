public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_1

extension SquareContracts1.BankAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByV1Id: ByV1Id.Interface, Sendable {
        public protocol Interface {
            func get(v1BankAccountId: String) async throws(Square.Failure) -> Square.GetBankAccountByV1IdResponse
        }
    }
}

extension SquareContracts1.BankAccounts.ByV1Id: HTTP.Interface {}

extension SquareContracts1.BankAccounts.ByV1Id.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bank-accounts/by-v1-id"
        \.v1BankAccountId
    }
}

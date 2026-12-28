import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Payout: Sendable {
        package let contract: SquareContracts.API
        package let payoutId: String
    }
}

extension Square.Path {
    public func payout(_ payoutId: String) -> Square.Path.Payout { .init(contract: contract, payoutId: payoutId) }
}

extension Square.Path.Payout {
    public func get() async throws(Square.Failure) -> Square.GetPayoutResponse { try await self.contract.payouts.get(payoutId: self.payoutId) }
}

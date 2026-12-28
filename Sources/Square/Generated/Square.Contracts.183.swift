import Square_Contracts_3
public import Square_Types
public import Square_Types_2

extension Square.Path.Terminals {
    public struct Checkout: Sendable {
        package let contract: SquareContracts.API
        package let checkoutId: String
    }
}

extension Square.Path.Terminals {
    public func checkout(_ checkoutId: String) -> Square.Path.Terminals.Checkout { .init(contract: contract, checkoutId: checkoutId) }
}

extension Square.Path.Terminals.Checkout {
    public func get() async throws(Square.Failure) -> Square.GetTerminalCheckoutResponse { try await self.contract.terminals.checkouts.get(checkoutId: self.checkoutId) }

    public func cancel() async throws(Square.Failure) -> Square.CancelTerminalCheckoutResponse { try await self.contract.terminals.checkouts.cancel(checkoutId: self.checkoutId) }

    public func dismiss() async throws(Square.Failure) -> Square.DismissTerminalCheckoutResponse { try await self.contract.terminals.checkouts.dismiss(checkoutId: self.checkoutId) }
}

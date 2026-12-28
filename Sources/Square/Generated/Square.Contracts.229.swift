import Square_Contracts_2
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Merchant: Sendable {
        package let contract: SquareContracts.API
        package let merchantId: String
    }
}

extension Square.Path {
    public func merchant(_ merchantId: String) -> Square.Path.Merchant { .init(contract: contract, merchantId: merchantId) }
}

extension Square.Path.Merchant {
    public func get() async throws(Square.Failure) -> Square.RetrieveMerchantResponse { try await self.contract.merchants.get(merchantId: self.merchantId) }
}

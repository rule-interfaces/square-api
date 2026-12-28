import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.ApplePay {
    public struct Domains: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.ApplePay {
    public var domains: Square.Path.ApplePay.Domains { .init(contract: contract) }
}

extension Square.Path.ApplePay.Domains {
    public func create(domainName: String) async throws(Square.Failure) -> Square.RegisterDomainResponse {
        try await self.contract.applePay.domains.create(SquareContracts1.ApplePay.Domains.Request.Create(domainName: domainName))
    }
}

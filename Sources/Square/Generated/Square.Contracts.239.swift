public import Square_Types

extension Square.Path {
    public struct Site: Sendable {
        package let contract: SquareContracts.API
        package let siteId: String
    }
}

extension Square.Path {
    public func site(_ siteId: String) -> Square.Path.Site { .init(contract: contract, siteId: siteId) }
}

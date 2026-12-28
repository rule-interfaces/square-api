public import Square_Types

extension Square {
    public struct Path: Sendable {
        package let contract: SquareContracts.API

        public init(_ api: SquareContracts.API) { contract = api }
    }
}

extension Square.Path {
    public struct Oauth2: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var oauth2: Square.Path.Oauth2 { .init(contract: contract) }
}

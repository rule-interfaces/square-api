public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.Catalog {
    public struct Images: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Catalog {
    public var images: Square.Path.Catalog.Images { .init(contract: contract) }
}

extension Square.Path.Catalog.Images {
    public func create(imageFile: HTTP.Body.Multipart.File? = nil, request: Square.Encoded<Square.CreateCatalogImageRequest>? = nil) async throws(Square.Failure) -> Square.CreateCatalogImageResponse {
        try await self.contract.catalog.images.create(SquareContracts1.Catalog.Images.Request.Create(imageFile: imageFile, request: request))
    }
}

public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Catalog {
    public struct Image: Sendable {
        package let contract: SquareContracts.API
        package let imageId: String
    }
}

extension Square.Path.Catalog {
    public func image(_ imageId: String) -> Square.Path.Catalog.Image { .init(contract: contract, imageId: imageId) }
}

extension Square.Path.Catalog.Image {
    public func replace(
        imageFile: HTTP.Body.Multipart.File? = nil,
        request: Square.Encoded<Square.UpdateCatalogImageRequest>? = nil
    ) async throws(Square.Failure) -> Square.UpdateCatalogImageResponse {
        try await self.contract.catalog.images.replace(imageId: self.imageId, SquareContracts1.Catalog.Images.Request.Replace(imageFile: imageFile, request: request))
    }
}

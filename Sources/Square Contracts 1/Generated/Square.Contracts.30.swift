public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts1.Catalog.Images.Request.Create) async throws(Square.Failure) -> Square.CreateCatalogImageResponse
            func replace(imageId: String, _ request: SquareContracts1.Catalog.Images.Request.Replace) async throws(Square.Failure) -> Square.UpdateCatalogImageResponse
        }
    }
}

extension SquareContracts1.Catalog.Images: HTTP.Interface {}

extension SquareContracts1.Catalog.Images.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/catalog/images"
        HTTP.Body.multipart(SquareContracts1.Catalog.Images.Request.Create.self)
    }
}

extension SquareContracts1.Catalog.Images.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/catalog/images"
        \.imageId
        HTTP.Body.multipart(SquareContracts1.Catalog.Images.Request.Replace.self)
    }
}

extension SquareContracts1.Catalog.Images {
    public enum Request {}
}

extension SquareContracts1.Catalog.Images.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var imageFile: HTTP.Body.Multipart.File?
        public var request: Square.Encoded<Square.CreateCatalogImageRequest>?

        public init(imageFile: HTTP.Body.Multipart.File? = nil, request: Square.Encoded<Square.CreateCatalogImageRequest>? = nil) {
            self.imageFile = imageFile
            self.request = request
        }
    }
}

extension SquareContracts1.Catalog.Images.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var imageFile: HTTP.Body.Multipart.File?
        public var request: Square.Encoded<Square.UpdateCatalogImageRequest>?

        public init(imageFile: HTTP.Body.Multipart.File? = nil, request: Square.Encoded<Square.UpdateCatalogImageRequest>? = nil) {
            self.imageFile = imageFile
            self.request = request
        }
    }
}

extension SquareContracts1.Catalog.Images.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(imageFile: files["image_file"]?.first, request: values.request)
    }

    public var values: Values { .init(request: request) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["image_file"] = imageFile.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["request": "application/json"] }
}

extension SquareContracts1.Catalog.Images.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var request: Square.Encoded<Square.CreateCatalogImageRequest>?

        public init(request: Square.Encoded<Square.CreateCatalogImageRequest>? = nil) {
            self.request = request
        }
    }
}

extension SquareContracts1.Catalog.Images.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(imageFile: files["image_file"]?.first, request: values.request)
    }

    public var values: Values { .init(request: request) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["image_file"] = imageFile.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["request": "application/json"] }
}

extension SquareContracts1.Catalog.Images.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var request: Square.Encoded<Square.UpdateCatalogImageRequest>?

        public init(request: Square.Encoded<Square.UpdateCatalogImageRequest>? = nil) {
            self.request = request
        }
    }
}

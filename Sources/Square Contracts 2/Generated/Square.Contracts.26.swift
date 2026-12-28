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

extension SquareContracts2.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func create(invoiceId: String, _ request: SquareContracts2.Invoices.Attachments.Request.Create) async throws(Square.Failure) -> Square.CreateInvoiceAttachmentResponse
            func delete(invoiceId: String, attachmentId: String) async throws(Square.Failure) -> Square.DeleteInvoiceAttachmentResponse
        }
    }
}

extension SquareContracts2.Invoices.Attachments: HTTP.Interface {}

extension SquareContracts2.Invoices.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoices"
        \.invoiceId
        "attachments"
        HTTP.Body.multipart(SquareContracts2.Invoices.Attachments.Request.Create.self)
    }
}

extension SquareContracts2.Invoices.Attachments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/invoices"
        \.invoiceId
        "attachments"
        \.attachmentId
    }
}

extension SquareContracts2.Invoices.Attachments {
    public enum Request {}
}

extension SquareContracts2.Invoices.Attachments.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var imageFile: HTTP.Body.Multipart.File?
        public var request: Square.Encoded<Square.CreateInvoiceAttachmentRequest>?

        public init(imageFile: HTTP.Body.Multipart.File? = nil, request: Square.Encoded<Square.CreateInvoiceAttachmentRequest>? = nil) {
            self.imageFile = imageFile
            self.request = request
        }
    }
}

extension SquareContracts2.Invoices.Attachments.Request.Create {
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

extension SquareContracts2.Invoices.Attachments.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var request: Square.Encoded<Square.CreateInvoiceAttachmentRequest>?

        public init(request: Square.Encoded<Square.CreateInvoiceAttachmentRequest>? = nil) {
            self.request = request
        }
    }
}

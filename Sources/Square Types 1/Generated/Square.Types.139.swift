public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceAttachment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var filename: String?
        public var description: String?
        public var filesize: Int64?
        public var hash: String?
        public var mimeType: String?
        public var uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            filename: String? = nil,
            description: String? = nil,
            filesize: Int64? = nil,
            hash: String? = nil,
            mimeType: String? = nil,
            uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.filename = filename
            self.description = description
            self.filesize = filesize
            self.hash = hash
            self.mimeType = mimeType
            self.uploadedAt = uploadedAt
        }
    }
}

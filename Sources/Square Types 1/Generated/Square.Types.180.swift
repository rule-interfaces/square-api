public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QrCodeOptions: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var body: String
        public var barcodeContents: String

        public init(title: String, body: String, barcodeContents: String) {
            self.title = title
            self.body = body
            self.barcodeContents = barcodeContents
        }
    }
}

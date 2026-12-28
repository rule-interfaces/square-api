public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateWebhookSubscriptionSignatureKeyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Square.Error]?
        public var signatureKey: String?

        public init(errors: [Square.Error]? = nil, signatureKey: String? = nil) {
            self.errors = errors
            self.signatureKey = signatureKey
        }
    }
}

extension Square.UpdateWebhookSubscriptionSignatureKeyResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errors": errors as Any,
                "signatureKey": signatureKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

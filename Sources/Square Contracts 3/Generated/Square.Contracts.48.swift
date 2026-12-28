public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts3.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts3.Webhooks.Subscriptions.Request.ListQuery) async throws(Square.Failure) -> Square.ListWebhookSubscriptionsResponse
            func create(_ request: SquareContracts3.Webhooks.Subscriptions.Request.Create) async throws(Square.Failure) -> Square.CreateWebhookSubscriptionResponse
            func get(subscriptionId: String) async throws(Square.Failure) -> Square.RetrieveWebhookSubscriptionResponse
            func update(subscriptionId: String, _ request: SquareContracts3.Webhooks.Subscriptions.Request.Update) async throws(Square.Failure) -> Square.UpdateWebhookSubscriptionResponse
            func delete(subscriptionId: String) async throws(Square.Failure) -> Square.DeleteWebhookSubscriptionResponse
            func signatureKey(
                subscriptionId: String,
                _ request: SquareContracts3.Webhooks.Subscriptions.Request.SignatureKey
            ) async throws(Square.Failure) -> Square.UpdateWebhookSubscriptionSignatureKeyResponse
            func test(subscriptionId: String, _ request: SquareContracts3.Webhooks.Subscriptions.Request.Test) async throws(Square.Failure) -> Square.TestWebhookSubscriptionResponse
        }
    }
}

extension SquareContracts3.Webhooks.Subscriptions: HTTP.Interface {}

extension SquareContracts3.Webhooks.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/webhooks/subscriptions"
        HTTP.Query.form(SquareContracts3.Webhooks.Subscriptions.Request.ListQuery.self)
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/webhooks/subscriptions"
        HTTP.Body.json(SquareContracts3.Webhooks.Subscriptions.Request.Create.self)
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/webhooks/subscriptions"
        \.subscriptionId
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/webhooks/subscriptions"
        \.subscriptionId
        HTTP.Body.json(SquareContracts3.Webhooks.Subscriptions.Request.Update.self)
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/webhooks/subscriptions"
        \.subscriptionId
    }
}

extension SquareContracts3.Webhooks.Subscriptions.SignatureKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/webhooks/subscriptions"
        \.subscriptionId
        "signature-key"
        HTTP.Body.json(SquareContracts3.Webhooks.Subscriptions.Request.SignatureKey.self)
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/webhooks/subscriptions"
        \.subscriptionId
        "test"
        HTTP.Body.json(SquareContracts3.Webhooks.Subscriptions.Request.Test.self)
    }
}

extension SquareContracts3.Webhooks.Subscriptions {
    public enum Request {}
}

extension SquareContracts3.Webhooks.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var includeDisabled: Bool?
        public var sortOrder: SquareContracts3.Webhooks.Subscriptions.Request.ListQuery.SortOrder?
        public var limit: Int64?

        public init(cursor: String? = nil, includeDisabled: Bool? = nil, sortOrder: SquareContracts3.Webhooks.Subscriptions.Request.ListQuery.SortOrder? = nil, limit: Int64? = nil) {
            self.cursor = cursor
            self.includeDisabled = includeDisabled
            self.sortOrder = sortOrder
            self.limit = limit
        }
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subscription: Square.WebhookSubscription
        public var idempotencyKey: String?

        public init(subscription: Square.WebhookSubscription, idempotencyKey: String? = nil) {
            self.subscription = subscription
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: Square.WebhookSubscription?

        public init(subscription: Square.WebhookSubscription? = nil) {
            self.subscription = subscription
        }
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureKey: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var eventType: String?

        public init(eventType: String? = nil) {
            self.eventType = eventType
        }
    }
}

extension SquareContracts3.Webhooks.Subscriptions.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension SquareContracts3.Webhooks.Subscriptions.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookSubscription: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var enabled: Bool?
        public var eventTypes: [String]?
        public var notificationUrl: String?
        public var apiVersion: String?
        public var signatureKey: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            name: String? = nil,
            enabled: Bool? = nil,
            eventTypes: [String]? = nil,
            notificationUrl: String? = nil,
            apiVersion: String? = nil,
            signatureKey: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.enabled = enabled
            self.eventTypes = eventTypes
            self.notificationUrl = notificationUrl
            self.apiVersion = apiVersion
            self.signatureKey = signatureKey
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Square.WebhookSubscription: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "name": name as Any,
                "enabled": enabled as Any,
                "eventTypes": eventTypes as Any,
                "notificationUrl": notificationUrl as Any,
                "apiVersion": apiVersion as Any,
                "signatureKey": signatureKey.map { _ in "hidden" } as Any,
                "createdAt": createdAt as Any,
                "updatedAt": updatedAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

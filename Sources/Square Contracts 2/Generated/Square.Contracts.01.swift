public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Square_Types
public import Square_Types_2

extension SquareContracts2.GiftCards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SquareContracts2.GiftCards.Activities.Request.ListQuery) async throws(Square.Failure) -> Square.ListGiftCardActivitiesResponse
            func create(_ request: SquareContracts2.GiftCards.Activities.Request.Create) async throws(Square.Failure) -> Square.CreateGiftCardActivityResponse
        }
    }
}

extension SquareContracts2.GiftCards.Activities: HTTP.Interface {}

extension SquareContracts2.GiftCards.Activities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/gift-cards/activities"
        HTTP.Query.form(SquareContracts2.GiftCards.Activities.Request.ListQuery.self)
    }
}

extension SquareContracts2.GiftCards.Activities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/gift-cards/activities"
        HTTP.Body.json(SquareContracts2.GiftCards.Activities.Request.Create.self)
    }
}

extension SquareContracts2.GiftCards.Activities {
    public enum Request {}
}

extension SquareContracts2.GiftCards.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var giftCardId: String?
        public var type: String?
        public var locationId: String?
        public var beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var cursor: String?
        public var sortOrder: String?

        public init(
            giftCardId: String? = nil,
            type: String? = nil,
            locationId: String? = nil,
            beginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            sortOrder: String? = nil
        ) {
            self.giftCardId = giftCardId
            self.type = type
            self.locationId = locationId
            self.beginTime = beginTime
            self.endTime = endTime
            self.limit = limit
            self.cursor = cursor
            self.sortOrder = sortOrder
        }
    }
}

extension SquareContracts2.GiftCards.Activities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var giftCardActivity: Square.GiftCardActivity

        @inline(never)
        public init(idempotencyKey: String, giftCardActivity: Square.GiftCardActivity) {
            self.idempotencyKey = idempotencyKey
            self.giftCardActivity = giftCardActivity
        }
    }
}

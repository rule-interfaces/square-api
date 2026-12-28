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
public import Square_Types_2

extension SquareContracts2.Loyalty.Programs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promotions: Promotions.Interface, Sendable {
        public protocol Interface {
            func list(programId: String, _ query: SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery) async throws(Square.Failure) -> Square.ListLoyaltyPromotionsResponse
            func create(programId: String, _ request: SquareContracts2.Loyalty.Programs.Promotions.Request.Create) async throws(Square.Failure) -> Square.CreateLoyaltyPromotionResponse
            func get(programId: String, promotionId: String) async throws(Square.Failure) -> Square.RetrieveLoyaltyPromotionResponse
            func cancel(programId: String, promotionId: String) async throws(Square.Failure) -> Square.CancelLoyaltyPromotionResponse
        }
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions: HTTP.Interface {}

extension SquareContracts2.Loyalty.Programs.Promotions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/loyalty/programs"
        \.programId
        "promotions"
        HTTP.Query.form(SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery.self)
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/programs"
        \.programId
        "promotions"
        HTTP.Body.json(SquareContracts2.Loyalty.Programs.Promotions.Request.Create.self)
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/loyalty/programs"
        \.programId
        "promotions"
        \.promotionId
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/loyalty/programs"
        \.programId
        "promotions"
        \.promotionId
        "cancel"
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions {
    public enum Request {}
}

extension SquareContracts2.Loyalty.Programs.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery.Status?
        public var cursor: String?
        public var limit: Int64?

        public init(status: SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery.Status? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.status = status
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var loyaltyPromotion: Square.LoyaltyPromotion
        public var idempotencyKey: String

        public init(loyaltyPromotion: Square.LoyaltyPromotion, idempotencyKey: String) {
            self.loyaltyPromotion = loyaltyPromotion
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension SquareContracts2.Loyalty.Programs.Promotions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case ended = "ENDED"
        case canceled = "CANCELED"
        case scheduled = "SCHEDULED"
    }
}

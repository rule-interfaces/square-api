public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1

extension SquareContracts3.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkSwapPlan: BulkSwapPlan.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SquareContracts3.Subscriptions.BulkSwapPlan.Request.Create) async throws(Square.Failure) -> Square.BulkSwapPlanResponse
        }
    }
}

extension SquareContracts3.Subscriptions.BulkSwapPlan: HTTP.Interface {}

extension SquareContracts3.Subscriptions.BulkSwapPlan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/subscriptions/bulk-swap-plan"
        HTTP.Body.json(SquareContracts3.Subscriptions.BulkSwapPlan.Request.Create.self)
    }
}

extension SquareContracts3.Subscriptions.BulkSwapPlan {
    public enum Request {}
}

extension SquareContracts3.Subscriptions.BulkSwapPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var newPlanVariationId: String
        public var oldPlanVariationId: String
        public var locationId: String

        public init(newPlanVariationId: String, oldPlanVariationId: String, locationId: String) {
            self.newPlanVariationId = newPlanVariationId
            self.oldPlanVariationId = oldPlanVariationId
            self.locationId = locationId
        }
    }
}

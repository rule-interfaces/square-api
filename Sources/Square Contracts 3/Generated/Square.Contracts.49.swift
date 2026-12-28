public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var eventTypes: SquareContracts3.Webhooks.EventTypes { get }
            var subscriptions: SquareContracts3.Webhooks.Subscriptions { get }
        }
    }
}

extension SquareContracts3.Webhooks: HTTP.Interface {}

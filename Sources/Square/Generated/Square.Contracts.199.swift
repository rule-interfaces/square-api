public import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path.V1Location {
    public struct Order: Sendable {
        package let contract: SquareContracts.API
        package let locationId: String
        package let orderId: String
    }
}

extension Square.Path.V1Location {
    public func order(_ orderId: String) -> Square.Path.V1Location.Order { .init(contract: contract, locationId: locationId, orderId: orderId) }
}

extension Square.Path.V1Location.Order {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Square.Failure) -> Square.V1Order { try await self.contract.v1.orders.get(locationId: self.locationId, orderId: self.orderId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        action: SquareContracts1.V1.Orders.Request.Update.Action,
        shippedTrackingNumber: String? = nil,
        completedNote: String? = nil,
        refundedNote: String? = nil,
        canceledNote: String? = nil
    ) async throws(Square.Failure) -> Square.V1Order {
        try await self.contract.v1.orders.update(
            locationId: self.locationId,
            orderId: self.orderId,
            SquareContracts1.V1.Orders.Request.Update(
                action: action,
                shippedTrackingNumber: shippedTrackingNumber,
                completedNote: completedNote,
                refundedNote: refundedNote,
                canceledNote: canceledNote
            )
        )
    }
}

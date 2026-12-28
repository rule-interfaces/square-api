public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Square_Types
public import Square_Types_2

extension SquareContracts1.Bookings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BusinessBookingProfile: BusinessBookingProfile.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Square.Failure) -> Square.RetrieveBusinessBookingProfileResponse
        }
    }
}

extension SquareContracts1.Bookings.BusinessBookingProfile: HTTP.Interface {}

extension SquareContracts1.Bookings.BusinessBookingProfile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/bookings/business-booking-profile"
    }
}

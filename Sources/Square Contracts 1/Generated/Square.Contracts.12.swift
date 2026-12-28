public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts1.Bookings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Availability: Availability.Interface, Sendable {
        public protocol Interface {
            var search: SquareContracts1.Bookings.Availability.Search { get }
        }
    }
}

extension SquareContracts1.Bookings.Availability: HTTP.Interface {}

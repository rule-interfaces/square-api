public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Square_Contracts_1
public import Square_Contracts_2
public import Square_Contracts_3

extension SquareContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var oauth2: SquareContracts1.Oauth2 { get }
            var v1: SquareContracts1.V1 { get }
            var applePay: SquareContracts1.ApplePay { get }
            var bankAccounts: SquareContracts1.BankAccounts { get }
            var bookings: SquareContracts1.Bookings { get }
            var cards: SquareContracts1.Cards { get }
            var cashDrawers: SquareContracts1.CashDrawers { get }
            var catalog: SquareContracts1.Catalog { get }
            var channels: SquareContracts1.Channels { get }
            var customers: SquareContracts1.Customers { get }
            var devices: SquareContracts1.Devices { get }
            var disputes: SquareContracts1.Disputes { get }
            var employees: SquareContracts1.Employees { get }
            var events: SquareContracts1.Events { get }
            var giftCards: SquareContracts2.GiftCards { get }
            var inventory: SquareContracts2.Inventory { get }
            var invoices: SquareContracts2.Invoices { get }
            var labor: SquareContracts2.Labor { get }
            var locations: SquareContracts2.Locations { get }
            var loyalty: SquareContracts2.Loyalty { get }
            var merchants: SquareContracts2.Merchants { get }
            var onlineCheckout: SquareContracts3.OnlineCheckout { get }
            var orders: SquareContracts3.Orders { get }
            var payments: SquareContracts3.Payments { get }
            var payouts: SquareContracts3.Payouts { get }
            var refunds: SquareContracts3.Refunds { get }
            var sites: SquareContracts3.Sites { get }
            var subscriptions: SquareContracts3.Subscriptions { get }
            var teamMembers: SquareContracts3.TeamMembers { get }
            var terminals: SquareContracts3.Terminals { get }
            var transferOrders: SquareContracts3.TransferOrders { get }
            var vendors: SquareContracts3.Vendors { get }
            var webhooks: SquareContracts3.Webhooks { get }
        }
    }
}

extension SquareContracts.API: HTTP.Interface {}

extension SquareContracts.API {
    public typealias Oauth2 = SquareContracts1.Oauth2
}

extension SquareContracts.API {
    public typealias V1 = SquareContracts1.V1
}

extension SquareContracts.API {
    public typealias ApplePay = SquareContracts1.ApplePay
}

extension SquareContracts.API {
    public typealias BankAccounts = SquareContracts1.BankAccounts
}

extension SquareContracts.API {
    public typealias Bookings = SquareContracts1.Bookings
}

extension SquareContracts.API {
    public typealias Cards = SquareContracts1.Cards
}

extension SquareContracts.API {
    public typealias CashDrawers = SquareContracts1.CashDrawers
}

extension SquareContracts.API {
    public typealias Catalog = SquareContracts1.Catalog
}

extension SquareContracts.API {
    public typealias Channels = SquareContracts1.Channels
}

extension SquareContracts.API {
    public typealias Customers = SquareContracts1.Customers
}

extension SquareContracts.API {
    public typealias Devices = SquareContracts1.Devices
}

extension SquareContracts.API {
    public typealias Disputes = SquareContracts1.Disputes
}

extension SquareContracts.API {
    public typealias Employees = SquareContracts1.Employees
}

extension SquareContracts.API {
    public typealias Events = SquareContracts1.Events
}

extension SquareContracts.API {
    public typealias GiftCards = SquareContracts2.GiftCards
}

extension SquareContracts.API {
    public typealias Inventory = SquareContracts2.Inventory
}

extension SquareContracts.API {
    public typealias Invoices = SquareContracts2.Invoices
}

extension SquareContracts.API {
    public typealias Labor = SquareContracts2.Labor
}

extension SquareContracts.API {
    public typealias Locations = SquareContracts2.Locations
}

extension SquareContracts.API {
    public typealias Loyalty = SquareContracts2.Loyalty
}

extension SquareContracts.API {
    public typealias Merchants = SquareContracts2.Merchants
}

extension SquareContracts.API {
    public typealias OnlineCheckout = SquareContracts3.OnlineCheckout
}

extension SquareContracts.API {
    public typealias Orders = SquareContracts3.Orders
}

extension SquareContracts.API {
    public typealias Payments = SquareContracts3.Payments
}

extension SquareContracts.API {
    public typealias Payouts = SquareContracts3.Payouts
}

extension SquareContracts.API {
    public typealias Refunds = SquareContracts3.Refunds
}

extension SquareContracts.API {
    public typealias Sites = SquareContracts3.Sites
}

extension SquareContracts.API {
    public typealias Subscriptions = SquareContracts3.Subscriptions
}

extension SquareContracts.API {
    public typealias TeamMembers = SquareContracts3.TeamMembers
}

extension SquareContracts.API {
    public typealias Terminals = SquareContracts3.Terminals
}

extension SquareContracts.API {
    public typealias TransferOrders = SquareContracts3.TransferOrders
}

extension SquareContracts.API {
    public typealias Vendors = SquareContracts3.Vendors
}

extension SquareContracts.API {
    public typealias Webhooks = SquareContracts3.Webhooks
}

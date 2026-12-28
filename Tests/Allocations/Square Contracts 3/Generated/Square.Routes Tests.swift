#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Square_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SquareContracts3.OnlineCheckout.LocationSettings.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.OnlineCheckout.LocationSettings.Get.route) }
            Self.record("SquareContracts3.OnlineCheckout.LocationSettings.Update.route", expected: 3) { Benchmark.consume(SquareContracts3.OnlineCheckout.LocationSettings.Update.route) }
            Self.record("SquareContracts3.OnlineCheckout.MerchantSettings.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.OnlineCheckout.MerchantSettings.Get.route) }
            Self.record("SquareContracts3.OnlineCheckout.MerchantSettings.Update.route", expected: 3) { Benchmark.consume(SquareContracts3.OnlineCheckout.MerchantSettings.Update.route) }
            Self.record("SquareContracts3.OnlineCheckout.PaymentLinks.List.route", expected: 2) { Benchmark.consume(SquareContracts3.OnlineCheckout.PaymentLinks.List.route) }
            Self.record("SquareContracts3.OnlineCheckout.PaymentLinks.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.OnlineCheckout.PaymentLinks.Create.route) }
            Self.record("SquareContracts3.OnlineCheckout.PaymentLinks.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.OnlineCheckout.PaymentLinks.Get.route) }
            Self.record("SquareContracts3.OnlineCheckout.PaymentLinks.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.OnlineCheckout.PaymentLinks.Update.route) }
            Self.record("SquareContracts3.OnlineCheckout.PaymentLinks.Delete.route", expected: 2) { Benchmark.consume(SquareContracts3.OnlineCheckout.PaymentLinks.Delete.route) }
            Self.record("SquareContracts3.Orders.BatchRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Orders.BatchRetrieve.Create.route) }
            Self.record("SquareContracts3.Orders.Calculate.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Orders.Calculate.Create.route) }
            Self.record("SquareContracts3.Orders.Clone.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Orders.Clone.Create.route) }
            Self.record("SquareContracts3.Orders.CustomAttributeDefinitions.List.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributeDefinitions.List.route) }
            Self.record("SquareContracts3.Orders.CustomAttributeDefinitions.Create.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributeDefinitions.Create.route) }
            Self.record("SquareContracts3.Orders.CustomAttributeDefinitions.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributeDefinitions.Get.route) }
            Self.record("SquareContracts3.Orders.CustomAttributeDefinitions.Update.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributeDefinitions.Update.route) }
            Self.record("SquareContracts3.Orders.CustomAttributeDefinitions.Delete.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributeDefinitions.Delete.route) }
            Self.record("SquareContracts3.Orders.CustomAttributes.BulkDelete.Create.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributes.BulkDelete.Create.route) }
            Self.record("SquareContracts3.Orders.CustomAttributes.BulkUpsert.Create.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributes.BulkUpsert.Create.route) }
            Self.record("SquareContracts3.Orders.CustomAttributes.List.route", expected: 4) { Benchmark.consume(SquareContracts3.Orders.CustomAttributes.List.route) }
            Self.record("SquareContracts3.Orders.CustomAttributes.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributes.Get.route) }
            Self.record("SquareContracts3.Orders.CustomAttributes.Upsert.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributes.Upsert.route) }
            Self.record("SquareContracts3.Orders.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.CustomAttributes.Delete.route) }
            Self.record("SquareContracts3.Orders.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Orders.Search.Create.route) }
            Self.record("SquareContracts3.Orders.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Orders.Create.route) }
            Self.record("SquareContracts3.Orders.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.Get.route) }
            Self.record("SquareContracts3.Orders.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.Orders.Update.route) }
            Self.record("SquareContracts3.Orders.Pay.route", expected: 3) { Benchmark.consume(SquareContracts3.Orders.Pay.route) }
            Self.record("SquareContracts3.Payments.Cancel.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Payments.Cancel.Create.route) }
            Self.record("SquareContracts3.Payments.List.route", expected: 2) { Benchmark.consume(SquareContracts3.Payments.List.route) }
            Self.record("SquareContracts3.Payments.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Payments.Create.route) }
            Self.record("SquareContracts3.Payments.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Payments.Get.route) }
            Self.record("SquareContracts3.Payments.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.Payments.Update.route) }
            Self.record("SquareContracts3.Payments.CancelPaymentId.route", expected: 3) { Benchmark.consume(SquareContracts3.Payments.CancelPaymentId.route) }
            Self.record("SquareContracts3.Payments.Complete.route", expected: 3) { Benchmark.consume(SquareContracts3.Payments.Complete.route) }
            Self.record("SquareContracts3.Payouts.PayoutEntries.List.route", expected: 3) { Benchmark.consume(SquareContracts3.Payouts.PayoutEntries.List.route) }
            Self.record("SquareContracts3.Payouts.List.route", expected: 2) { Benchmark.consume(SquareContracts3.Payouts.List.route) }
            Self.record("SquareContracts3.Payouts.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Payouts.Get.route) }
            Self.record("SquareContracts3.Refunds.List.route", expected: 2) { Benchmark.consume(SquareContracts3.Refunds.List.route) }
            Self.record("SquareContracts3.Refunds.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Refunds.Create.route) }
            Self.record("SquareContracts3.Refunds.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Refunds.Get.route) }
            Self.record("SquareContracts3.Sites.Snippet.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.Sites.Snippet.Get.route) }
            Self.record("SquareContracts3.Sites.Snippet.Upsert.route", expected: 3) { Benchmark.consume(SquareContracts3.Sites.Snippet.Upsert.route) }
            Self.record("SquareContracts3.Sites.Snippet.Delete.route", expected: 3) { Benchmark.consume(SquareContracts3.Sites.Snippet.Delete.route) }
            Self.record("SquareContracts3.Sites.List.route", expected: 2) { Benchmark.consume(SquareContracts3.Sites.List.route) }
            Self.record("SquareContracts3.Subscriptions.BulkSwapPlan.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Subscriptions.BulkSwapPlan.Create.route) }
            Self.record("SquareContracts3.Subscriptions.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Subscriptions.Search.Create.route) }
            Self.record("SquareContracts3.Subscriptions.Actions.Delete.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.Actions.Delete.route) }
            Self.record("SquareContracts3.Subscriptions.Events.List.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.Events.List.route) }
            Self.record("SquareContracts3.Subscriptions.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Subscriptions.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SquareContracts3.Subscriptions.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Subscriptions.Get.route) }
            Self.record("SquareContracts3.Subscriptions.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.Subscriptions.Update.route) }
            Self.record("SquareContracts3.Subscriptions.BillingAnchor.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.BillingAnchor.route) }
            Self.record("SquareContracts3.Subscriptions.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.Cancel.route) }
            Self.record("SquareContracts3.Subscriptions.Pause.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.Pause.route) }
            Self.record("SquareContracts3.Subscriptions.Resume.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.Resume.route) }
            Self.record("SquareContracts3.Subscriptions.SwapPlan.route", expected: 3) { Benchmark.consume(SquareContracts3.Subscriptions.SwapPlan.route) }
            Self.record("SquareContracts3.TeamMembers.BulkCreate.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.BulkCreate.Create.route) }
            Self.record("SquareContracts3.TeamMembers.BulkUpdate.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.BulkUpdate.Create.route) }
            Self.record("SquareContracts3.TeamMembers.Jobs.List.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Jobs.List.route) }
            Self.record("SquareContracts3.TeamMembers.Jobs.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Jobs.Create.route) }
            Self.record("SquareContracts3.TeamMembers.Jobs.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Jobs.Get.route) }
            Self.record("SquareContracts3.TeamMembers.Jobs.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Jobs.Update.route) }
            Self.record("SquareContracts3.TeamMembers.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Search.Create.route) }
            Self.record("SquareContracts3.TeamMembers.WageSetting.Get.route", expected: 4) { Benchmark.consume(SquareContracts3.TeamMembers.WageSetting.Get.route) }
            Self.record("SquareContracts3.TeamMembers.WageSetting.Replace.route", expected: 4) { Benchmark.consume(SquareContracts3.TeamMembers.WageSetting.Replace.route) }
            Self.record("SquareContracts3.TeamMembers.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Create.route) }
            Self.record("SquareContracts3.TeamMembers.Get.route", expected: 3) { Benchmark.consume(SquareContracts3.TeamMembers.Get.route) }
            Self.record("SquareContracts3.TeamMembers.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.TeamMembers.Update.route) }
            Self.record("SquareContracts3.Terminals.Actions.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Actions.Search.Create.route) }
            Self.record("SquareContracts3.Terminals.Actions.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Actions.Create.route) }
            Self.record("SquareContracts3.Terminals.Actions.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Actions.Get.route) }
            Self.record("SquareContracts3.Terminals.Actions.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts3.Terminals.Actions.Cancel.route) }
            Self.record("SquareContracts3.Terminals.Actions.Dismiss.route", expected: 3) { Benchmark.consume(SquareContracts3.Terminals.Actions.Dismiss.route) }
            Self.record("SquareContracts3.Terminals.Checkouts.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Checkouts.Search.Create.route) }
            Self.record("SquareContracts3.Terminals.Checkouts.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Checkouts.Create.route) }
            Self.record("SquareContracts3.Terminals.Checkouts.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Checkouts.Get.route) }
            Self.record("SquareContracts3.Terminals.Checkouts.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts3.Terminals.Checkouts.Cancel.route) }
            Self.record("SquareContracts3.Terminals.Checkouts.Dismiss.route", expected: 3) { Benchmark.consume(SquareContracts3.Terminals.Checkouts.Dismiss.route) }
            Self.record("SquareContracts3.Terminals.Refunds.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Refunds.Search.Create.route) }
            Self.record("SquareContracts3.Terminals.Refunds.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Refunds.Create.route) }
            Self.record("SquareContracts3.Terminals.Refunds.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Terminals.Refunds.Get.route) }
            Self.record("SquareContracts3.Terminals.Refunds.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts3.Terminals.Refunds.Cancel.route) }
            Self.record("SquareContracts3.Terminals.Refunds.Dismiss.route", expected: 3) { Benchmark.consume(SquareContracts3.Terminals.Refunds.Dismiss.route) }
            Self.record("SquareContracts3.TransferOrders.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TransferOrders.Search.Create.route) }
            Self.record("SquareContracts3.TransferOrders.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.TransferOrders.Create.route) }
            Self.record("SquareContracts3.TransferOrders.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.TransferOrders.Get.route) }
            Self.record("SquareContracts3.TransferOrders.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.TransferOrders.Update.route) }
            Self.record("SquareContracts3.TransferOrders.Delete.route", expected: 2) { Benchmark.consume(SquareContracts3.TransferOrders.Delete.route) }
            Self.record("SquareContracts3.TransferOrders.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts3.TransferOrders.Cancel.route) }
            Self.record("SquareContracts3.TransferOrders.Receive.route", expected: 3) { Benchmark.consume(SquareContracts3.TransferOrders.Receive.route) }
            Self.record("SquareContracts3.TransferOrders.Start.route", expected: 3) { Benchmark.consume(SquareContracts3.TransferOrders.Start.route) }
            Self.record("SquareContracts3.Vendors.BulkCreate.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Vendors.BulkCreate.Create.route) }
            Self.record("SquareContracts3.Vendors.BulkRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Vendors.BulkRetrieve.Create.route) }
            Self.record("SquareContracts3.Vendors.BulkUpdate.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.Vendors.BulkUpdate.Update.route) }
            Self.record("SquareContracts3.Vendors.Create.Run.route", expected: 2) { Benchmark.consume(SquareContracts3.Vendors.Create.Run.route) }
            Self.record("SquareContracts3.Vendors.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Vendors.Search.Create.route) }
            Self.record("SquareContracts3.Vendors.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Vendors.Get.route) }
            Self.record("SquareContracts3.Vendors.Update.route", expected: 3) { Benchmark.consume(SquareContracts3.Vendors.Update.route) }
            Self.record("SquareContracts3.Webhooks.EventTypes.List.route", expected: 2) { Benchmark.consume(SquareContracts3.Webhooks.EventTypes.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("SquareContracts3.Webhooks.Subscriptions.List.route", expected: 2) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.List.route) }
            Self.record("SquareContracts3.Webhooks.Subscriptions.Create.route", expected: 2) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.Create.route) }
            Self.record("SquareContracts3.Webhooks.Subscriptions.Get.route", expected: 2) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.Get.route) }
            Self.record("SquareContracts3.Webhooks.Subscriptions.Update.route", expected: 2) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.Update.route) }
            Self.record("SquareContracts3.Webhooks.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.Delete.route) }
            Self.record("SquareContracts3.Webhooks.Subscriptions.SignatureKey.route", expected: 3) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.SignatureKey.route) }
            Self.record("SquareContracts3.Webhooks.Subscriptions.Test.route", expected: 3) { Benchmark.consume(SquareContracts3.Webhooks.Subscriptions.Test.route) }
        }
    }
#endif

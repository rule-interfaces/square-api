#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Square_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SquareContracts1.Oauth2.Revoke.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Oauth2.Revoke.Create.route) }
            Self.record("SquareContracts1.Oauth2.Token.Status.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Oauth2.Token.Status.Create.route) }
            Self.record("SquareContracts1.Oauth2.Token.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Oauth2.Token.Create.route) }
            Self.record("SquareContracts1.V1.Orders.List.route", expected: 3) { Benchmark.consume(SquareContracts1.V1.Orders.List.route) }
            Self.record("SquareContracts1.V1.Orders.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.V1.Orders.Get.route) }
            Self.record("SquareContracts1.V1.Orders.Update.route", expected: 3) { Benchmark.consume(SquareContracts1.V1.Orders.Update.route) }
            Self.record("SquareContracts1.ApplePay.Domains.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.ApplePay.Domains.Create.route) }
            Self.record("SquareContracts1.BankAccounts.ByV1Id.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.BankAccounts.ByV1Id.Get.route) }
            Self.record("SquareContracts1.BankAccounts.List.route", expected: 2) { Benchmark.consume(SquareContracts1.BankAccounts.List.route) }
            Self.record("SquareContracts1.BankAccounts.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.BankAccounts.Create.route) }
            Self.record("SquareContracts1.BankAccounts.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.BankAccounts.Get.route) }
            Self.record("SquareContracts1.BankAccounts.Disable.route", expected: 3) { Benchmark.consume(SquareContracts1.BankAccounts.Disable.route) }
            Self.record("SquareContracts1.Bookings.Availability.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Bookings.Availability.Search.Create.route) }
            Self.record("SquareContracts1.Bookings.BulkRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Bookings.BulkRetrieve.Create.route) }
            Self.record("SquareContracts1.Bookings.BusinessBookingProfile.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.BusinessBookingProfile.Get.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributeDefinitions.List.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributeDefinitions.List.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributeDefinitions.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributeDefinitions.Create.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributeDefinitions.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributeDefinitions.Get.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributeDefinitions.Update.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributeDefinitions.Update.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributeDefinitions.Delete.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributeDefinitions.Delete.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributes.BulkDelete.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributes.BulkDelete.Create.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributes.BulkUpsert.Create.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributes.List.route", expected: 4) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributes.List.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributes.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributes.Get.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributes.Upsert.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributes.Upsert.route) }
            Self.record("SquareContracts1.Bookings.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.CustomAttributes.Delete.route) }
            Self.record("SquareContracts1.Bookings.LocationBookingProfiles.List.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.LocationBookingProfiles.List.route) }
            Self.record("SquareContracts1.Bookings.LocationBookingProfiles.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.LocationBookingProfiles.Get.route) }
            Self.record("SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Create.route", expected: 3) {
                Benchmark.consume(SquareContracts1.Bookings.TeamMemberBookingProfiles.BulkRetrieve.Create.route)
            }
            Self.record("SquareContracts1.Bookings.TeamMemberBookingProfiles.List.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.TeamMemberBookingProfiles.List.route) }
            Self.record("SquareContracts1.Bookings.TeamMemberBookingProfiles.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.TeamMemberBookingProfiles.Get.route) }
            Self.record("SquareContracts1.Bookings.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Bookings.List.route) }
            Self.record("SquareContracts1.Bookings.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Bookings.Create.route) }
            Self.record("SquareContracts1.Bookings.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.Get.route) }
            Self.record("SquareContracts1.Bookings.Update.route", expected: 2) { Benchmark.consume(SquareContracts1.Bookings.Update.route) }
            Self.record("SquareContracts1.Bookings.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts1.Bookings.Cancel.route) }
            Self.record("SquareContracts1.Cards.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Cards.List.route) }
            Self.record("SquareContracts1.Cards.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Cards.Create.route) }
            Self.record("SquareContracts1.Cards.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Cards.Get.route) }
            Self.record("SquareContracts1.Cards.Disable.route", expected: 3) { Benchmark.consume(SquareContracts1.Cards.Disable.route) }
            Self.record("SquareContracts1.CashDrawers.Shifts.Events.List.route", expected: 3) { Benchmark.consume(SquareContracts1.CashDrawers.Shifts.Events.List.route) }
            Self.record("SquareContracts1.CashDrawers.Shifts.List.route", expected: 2) { Benchmark.consume(SquareContracts1.CashDrawers.Shifts.List.route) }
            Self.record("SquareContracts1.CashDrawers.Shifts.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.CashDrawers.Shifts.Get.route) }
            Self.record("SquareContracts1.Catalog.BatchDelete.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.BatchDelete.Create.route) }
            Self.record("SquareContracts1.Catalog.BatchRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.BatchRetrieve.Create.route) }
            Self.record("SquareContracts1.Catalog.BatchUpsert.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.BatchUpsert.Create.route) }
            Self.record("SquareContracts1.Catalog.Images.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Images.Create.route) }
            Self.record("SquareContracts1.Catalog.Images.Replace.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Images.Replace.route) }
            Self.record("SquareContracts1.Catalog.Info.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Info.Get.route) }
            Self.record("SquareContracts1.Catalog.List.Run.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.List.Run.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SquareContracts1.Catalog.Object.Upsert.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Object.Upsert.route) }
            Self.record("SquareContracts1.Catalog.Object.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Object.Get.route) }
            Self.record("SquareContracts1.Catalog.Object.Delete.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Object.Delete.route) }
            Self.record("SquareContracts1.Catalog.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Catalog.Search.Create.route) }
            Self.record("SquareContracts1.Catalog.SearchCatalogItems.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Catalog.SearchCatalogItems.Create.route) }
            Self.record("SquareContracts1.Catalog.UpdateItemModifierLists.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Catalog.UpdateItemModifierLists.Create.route) }
            Self.record("SquareContracts1.Catalog.UpdateItemTaxes.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Catalog.UpdateItemTaxes.Create.route) }
            Self.record("SquareContracts1.Channels.BulkRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Channels.BulkRetrieve.Create.route) }
            Self.record("SquareContracts1.Channels.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Channels.List.route) }
            Self.record("SquareContracts1.Channels.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Channels.Get.route) }
            Self.record("SquareContracts1.Customers.BulkCreate.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.BulkCreate.Create.route) }
            Self.record("SquareContracts1.Customers.BulkDelete.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.BulkDelete.Create.route) }
            Self.record("SquareContracts1.Customers.BulkRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.BulkRetrieve.Create.route) }
            Self.record("SquareContracts1.Customers.BulkUpdate.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.BulkUpdate.Create.route) }
            Self.record("SquareContracts1.Customers.CustomAttributeDefinitions.List.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributeDefinitions.List.route) }
            Self.record("SquareContracts1.Customers.CustomAttributeDefinitions.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributeDefinitions.Create.route) }
            Self.record("SquareContracts1.Customers.CustomAttributeDefinitions.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributeDefinitions.Get.route) }
            Self.record("SquareContracts1.Customers.CustomAttributeDefinitions.Update.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributeDefinitions.Update.route) }
            Self.record("SquareContracts1.Customers.CustomAttributeDefinitions.Delete.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributeDefinitions.Delete.route) }
            Self.record("SquareContracts1.Customers.CustomAttributes.BulkUpsert.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributes.BulkUpsert.Create.route) }
            Self.record("SquareContracts1.Customers.CustomAttributes.List.route", expected: 4) { Benchmark.consume(SquareContracts1.Customers.CustomAttributes.List.route) }
            Self.record("SquareContracts1.Customers.CustomAttributes.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributes.Get.route) }
            Self.record("SquareContracts1.Customers.CustomAttributes.Upsert.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributes.Upsert.route) }
            Self.record("SquareContracts1.Customers.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.CustomAttributes.Delete.route) }
            Self.record("SquareContracts1.Customers.Groups.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Groups.List.route) }
            Self.record("SquareContracts1.Customers.Groups.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Groups.Create.route) }
            Self.record("SquareContracts1.Customers.Groups.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Groups.Get.route) }
            Self.record("SquareContracts1.Customers.Groups.Update.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Groups.Update.route) }
            Self.record("SquareContracts1.Customers.Groups.DeleteGroupId.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Groups.DeleteGroupId.route) }
            Self.record("SquareContracts1.Customers.Groups.Add.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.Groups.Add.route) }
            Self.record("SquareContracts1.Customers.Groups.DeleteCustomerId.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.Groups.DeleteCustomerId.route) }
            Self.record("SquareContracts1.Customers.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Search.Create.route) }
            Self.record("SquareContracts1.Customers.Segments.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Segments.List.route) }
            Self.record("SquareContracts1.Customers.Segments.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Segments.Get.route) }
            Self.record("SquareContracts1.Customers.Cards.Create.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.Cards.Create.route) }
            Self.record("SquareContracts1.Customers.Cards.Delete.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.Cards.Delete.route) }
            Self.record("SquareContracts1.Customers.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.List.route) }
            Self.record("SquareContracts1.Customers.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Create.route) }
            Self.record("SquareContracts1.Customers.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Customers.Get.route) }
            Self.record("SquareContracts1.Customers.Update.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Update.route) }
            Self.record("SquareContracts1.Customers.Delete.route", expected: 2) { Benchmark.consume(SquareContracts1.Customers.Delete.route) }
            Self.record("SquareContracts1.Devices.Codes.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Devices.Codes.List.route) }
            Self.record("SquareContracts1.Devices.Codes.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Devices.Codes.Create.route) }
            Self.record("SquareContracts1.Devices.Codes.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Devices.Codes.Get.route) }
            Self.record("SquareContracts1.Devices.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Devices.List.route) }
            Self.record("SquareContracts1.Devices.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Devices.Get.route) }
            Self.record("SquareContracts1.Disputes.Evidence.List.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.Evidence.List.route) }
            Self.record("SquareContracts1.Disputes.Evidence.Get.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.Evidence.Get.route) }
            Self.record("SquareContracts1.Disputes.Evidence.Delete.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.Evidence.Delete.route) }
            Self.record("SquareContracts1.Disputes.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Disputes.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("SquareContracts1.Disputes.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Disputes.Get.route) }
            Self.record("SquareContracts1.Disputes.Accept.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.Accept.route) }
            Self.record("SquareContracts1.Disputes.EvidenceFiles.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.EvidenceFiles.route) }
            Self.record("SquareContracts1.Disputes.EvidenceText.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.EvidenceText.route) }
            Self.record("SquareContracts1.Disputes.SubmitEvidence.route", expected: 3) { Benchmark.consume(SquareContracts1.Disputes.SubmitEvidence.route) }
            Self.record("SquareContracts1.Employees.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Employees.List.route) }
            Self.record("SquareContracts1.Employees.Get.route", expected: 2) { Benchmark.consume(SquareContracts1.Employees.Get.route) }
            Self.record("SquareContracts1.Events.Disable.Run.route", expected: 2) { Benchmark.consume(SquareContracts1.Events.Disable.Run.route) }
            Self.record("SquareContracts1.Events.Enable.Run.route", expected: 2) { Benchmark.consume(SquareContracts1.Events.Enable.Run.route) }
            Self.record("SquareContracts1.Events.Types.List.route", expected: 2) { Benchmark.consume(SquareContracts1.Events.Types.List.route) }
            Self.record("SquareContracts1.Events.Create.route", expected: 2) { Benchmark.consume(SquareContracts1.Events.Create.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Square_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SquareContracts2.GiftCards.Activities.List.route", expected: 2) { Benchmark.consume(SquareContracts2.GiftCards.Activities.List.route) }
            Self.record("SquareContracts2.GiftCards.Activities.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.GiftCards.Activities.Create.route) }
            Self.record("SquareContracts2.GiftCards.FromGan.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.GiftCards.FromGan.Create.route) }
            Self.record("SquareContracts2.GiftCards.FromNonce.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.GiftCards.FromNonce.Create.route) }
            Self.record("SquareContracts2.GiftCards.List.route", expected: 2) { Benchmark.consume(SquareContracts2.GiftCards.List.route) }
            Self.record("SquareContracts2.GiftCards.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.GiftCards.Create.route) }
            Self.record("SquareContracts2.GiftCards.LinkCustomer.route", expected: 3) { Benchmark.consume(SquareContracts2.GiftCards.LinkCustomer.route) }
            Self.record("SquareContracts2.GiftCards.UnlinkCustomer.route", expected: 3) { Benchmark.consume(SquareContracts2.GiftCards.UnlinkCustomer.route) }
            Self.record("SquareContracts2.GiftCards.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.GiftCards.Get.route) }
            Self.record("SquareContracts2.Inventory.AdjustmentReasons.Create.Run.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.AdjustmentReasons.Create.Run.route) }
            Self.record("SquareContracts2.Inventory.AdjustmentReasons.Delete.Run.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.AdjustmentReasons.Delete.Run.route) }
            Self.record("SquareContracts2.Inventory.AdjustmentReasons.Restore.Run.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.AdjustmentReasons.Restore.Run.route) }
            Self.record("SquareContracts2.Inventory.AdjustmentReasons.Retrieve.Run.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.AdjustmentReasons.Retrieve.Run.route) }
            Self.record("SquareContracts2.Inventory.AdjustmentReasons.Update.Run.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.AdjustmentReasons.Update.Run.route) }
            Self.record("SquareContracts2.Inventory.AdjustmentReasons.List.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.AdjustmentReasons.List.route) }
            Self.record("SquareContracts2.Inventory.Adjustment.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.Adjustment.Get.route) }
            Self.record("SquareContracts2.Inventory.Adjustments.Update.Run.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.Adjustments.Update.Run.route) }
            Self.record("SquareContracts2.Inventory.Adjustments.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.Adjustments.Get.route) }
            Self.record("SquareContracts2.Inventory.BatchChange.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.BatchChange.Create.route) }
            Self.record("SquareContracts2.Inventory.BatchRetrieveChanges.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.BatchRetrieveChanges.Create.route) }
            Self.record("SquareContracts2.Inventory.BatchRetrieveCounts.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.BatchRetrieveCounts.Create.route) }
            Self.record("SquareContracts2.Inventory.Changes.BatchCreate.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.Changes.BatchCreate.Create.route) }
            Self.record("SquareContracts2.Inventory.Changes.BatchRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.Changes.BatchRetrieve.Create.route) }
            Self.record("SquareContracts2.Inventory.Changes.Get.route", expected: 4) { Benchmark.consume(SquareContracts2.Inventory.Changes.Get.route) }
            Self.record("SquareContracts2.Inventory.Counts.BatchRetrieve.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.Counts.BatchRetrieve.Create.route) }
            Self.record("SquareContracts2.Inventory.PhysicalCount.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.PhysicalCount.Get.route) }
            Self.record("SquareContracts2.Inventory.PhysicalCounts.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Inventory.PhysicalCounts.Get.route) }
            Self.record("SquareContracts2.Inventory.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Inventory.Get.route) }
            Self.record("SquareContracts2.Invoices.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Invoices.Search.Create.route) }
            Self.record("SquareContracts2.Invoices.Attachments.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Invoices.Attachments.Create.route) }
            Self.record("SquareContracts2.Invoices.Attachments.Delete.route", expected: 3) { Benchmark.consume(SquareContracts2.Invoices.Attachments.Delete.route) }
            Self.record("SquareContracts2.Invoices.List.route", expected: 2) { Benchmark.consume(SquareContracts2.Invoices.List.route) }
            Self.record("SquareContracts2.Invoices.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Invoices.Create.route) }
            Self.record("SquareContracts2.Invoices.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Invoices.Get.route) }
            Self.record("SquareContracts2.Invoices.Update.route", expected: 2) { Benchmark.consume(SquareContracts2.Invoices.Update.route) }
            Self.record("SquareContracts2.Invoices.Delete.route", expected: 2) { Benchmark.consume(SquareContracts2.Invoices.Delete.route) }
            Self.record("SquareContracts2.Invoices.Cancel.route", expected: 3) { Benchmark.consume(SquareContracts2.Invoices.Cancel.route) }
            Self.record("SquareContracts2.Invoices.Publish.route", expected: 3) { Benchmark.consume(SquareContracts2.Invoices.Publish.route) }
            Self.record("SquareContracts2.Labor.BreakTypes.List.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.BreakTypes.List.route) }
            Self.record("SquareContracts2.Labor.BreakTypes.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.BreakTypes.Create.route) }
            Self.record("SquareContracts2.Labor.BreakTypes.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.BreakTypes.Get.route) }
            Self.record("SquareContracts2.Labor.BreakTypes.Update.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.BreakTypes.Update.route) }
            Self.record("SquareContracts2.Labor.BreakTypes.Delete.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.BreakTypes.Delete.route) }
            Self.record("SquareContracts2.Labor.EmployeeWages.List.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.EmployeeWages.List.route) }
            Self.record("SquareContracts2.Labor.EmployeeWages.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.EmployeeWages.Get.route) }
            Self.record("SquareContracts2.Labor.ScheduledShifts.BulkPublish.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.ScheduledShifts.BulkPublish.Create.route) }
            Self.record("SquareContracts2.Labor.ScheduledShifts.Search.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.ScheduledShifts.Search.Create.route) }
            Self.record("SquareContracts2.Labor.ScheduledShifts.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.ScheduledShifts.Create.route) }
            Self.record("SquareContracts2.Labor.ScheduledShifts.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.ScheduledShifts.Get.route) }
            Self.record("SquareContracts2.Labor.ScheduledShifts.Update.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.ScheduledShifts.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SquareContracts2.Labor.ScheduledShifts.Publish.route", expected: 4) { Benchmark.consume(SquareContracts2.Labor.ScheduledShifts.Publish.route) }
            Self.record("SquareContracts2.Labor.Shifts.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Shifts.Search.Create.route) }
            Self.record("SquareContracts2.Labor.Shifts.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Shifts.Create.route) }
            Self.record("SquareContracts2.Labor.Shifts.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Shifts.Get.route) }
            Self.record("SquareContracts2.Labor.Shifts.Update.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Shifts.Update.route) }
            Self.record("SquareContracts2.Labor.Shifts.Delete.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Shifts.Delete.route) }
            Self.record("SquareContracts2.Labor.TeamMemberWages.List.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.TeamMemberWages.List.route) }
            Self.record("SquareContracts2.Labor.TeamMemberWages.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.TeamMemberWages.Get.route) }
            Self.record("SquareContracts2.Labor.Timecards.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Timecards.Search.Create.route) }
            Self.record("SquareContracts2.Labor.Timecards.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Timecards.Create.route) }
            Self.record("SquareContracts2.Labor.Timecards.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Timecards.Get.route) }
            Self.record("SquareContracts2.Labor.Timecards.Update.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Timecards.Update.route) }
            Self.record("SquareContracts2.Labor.Timecards.Delete.route", expected: 2) { Benchmark.consume(SquareContracts2.Labor.Timecards.Delete.route) }
            Self.record("SquareContracts2.Labor.WorkweekConfigs.List.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.WorkweekConfigs.List.route) }
            Self.record("SquareContracts2.Labor.WorkweekConfigs.Update.route", expected: 3) { Benchmark.consume(SquareContracts2.Labor.WorkweekConfigs.Update.route) }
            Self.record("SquareContracts2.Locations.CustomAttributeDefinitions.List.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributeDefinitions.List.route) }
            Self.record("SquareContracts2.Locations.CustomAttributeDefinitions.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributeDefinitions.Create.route) }
            Self.record("SquareContracts2.Locations.CustomAttributeDefinitions.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributeDefinitions.Get.route) }
            Self.record("SquareContracts2.Locations.CustomAttributeDefinitions.Update.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributeDefinitions.Update.route) }
            Self.record("SquareContracts2.Locations.CustomAttributeDefinitions.Delete.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributeDefinitions.Delete.route) }
            Self.record("SquareContracts2.Locations.CustomAttributes.BulkDelete.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributes.BulkDelete.Create.route) }
            Self.record("SquareContracts2.Locations.CustomAttributes.BulkUpsert.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributes.BulkUpsert.Create.route) }
            Self.record("SquareContracts2.Locations.CustomAttributes.List.route", expected: 4) { Benchmark.consume(SquareContracts2.Locations.CustomAttributes.List.route) }
            Self.record("SquareContracts2.Locations.CustomAttributes.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributes.Get.route) }
            Self.record("SquareContracts2.Locations.CustomAttributes.Upsert.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributes.Upsert.route) }
            Self.record("SquareContracts2.Locations.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.CustomAttributes.Delete.route) }
            Self.record("SquareContracts2.Locations.Transactions.List.route", expected: 4) { Benchmark.consume(SquareContracts2.Locations.Transactions.List.route) }
            Self.record("SquareContracts2.Locations.Transactions.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.Transactions.Get.route) }
            Self.record("SquareContracts2.Locations.List.route", expected: 2) { Benchmark.consume(SquareContracts2.Locations.List.route) }
            Self.record("SquareContracts2.Locations.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Locations.Create.route) }
            Self.record("SquareContracts2.Locations.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.Get.route) }
            Self.record("SquareContracts2.Locations.Update.route", expected: 2) { Benchmark.consume(SquareContracts2.Locations.Update.route) }
            Self.record("SquareContracts2.Locations.Checkouts.route", expected: 3) { Benchmark.consume(SquareContracts2.Locations.Checkouts.route) }
            Self.record("SquareContracts2.Loyalty.Accounts.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Accounts.Search.Create.route) }
            Self.record("SquareContracts2.Loyalty.Accounts.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Accounts.Create.route) }
            Self.record("SquareContracts2.Loyalty.Accounts.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Accounts.Get.route) }
            Self.record("SquareContracts2.Loyalty.Accounts.Accumulate.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Accounts.Accumulate.route) }
            Self.record("SquareContracts2.Loyalty.Accounts.Adjust.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Accounts.Adjust.route) }
            Self.record("SquareContracts2.Loyalty.Events.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Events.Search.Create.route) }
            Self.record("SquareContracts2.Loyalty.Programs.Promotions.List.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Programs.Promotions.List.route) }
            Self.record("SquareContracts2.Loyalty.Programs.Promotions.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Programs.Promotions.Create.route) }
            Self.record("SquareContracts2.Loyalty.Programs.Promotions.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Programs.Promotions.Get.route) }
            Self.record("SquareContracts2.Loyalty.Programs.Promotions.Cancel.route", expected: 4) { Benchmark.consume(SquareContracts2.Loyalty.Programs.Promotions.Cancel.route) }
            Self.record("SquareContracts2.Loyalty.Programs.List.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Programs.List.route) }
            Self.record("SquareContracts2.Loyalty.Programs.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Programs.Get.route) }
            Self.record("SquareContracts2.Loyalty.Programs.Calculate.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Programs.Calculate.route) }
            Self.record("SquareContracts2.Loyalty.Rewards.Search.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Rewards.Search.Create.route) }
            Self.record("SquareContracts2.Loyalty.Rewards.Create.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Rewards.Create.route) }
            Self.record("SquareContracts2.Loyalty.Rewards.Get.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Rewards.Get.route) }
            Self.record("SquareContracts2.Loyalty.Rewards.Delete.route", expected: 2) { Benchmark.consume(SquareContracts2.Loyalty.Rewards.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("SquareContracts2.Loyalty.Rewards.Redeem.route", expected: 3) { Benchmark.consume(SquareContracts2.Loyalty.Rewards.Redeem.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributeDefinitions.List.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributeDefinitions.List.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributeDefinitions.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributeDefinitions.Create.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributeDefinitions.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributeDefinitions.Get.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributeDefinitions.Update.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributeDefinitions.Update.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributeDefinitions.Delete.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributeDefinitions.Delete.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributes.BulkDelete.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributes.BulkDelete.Create.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributes.BulkUpsert.Create.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributes.BulkUpsert.Create.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributes.List.route", expected: 4) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributes.List.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributes.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributes.Get.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributes.Upsert.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributes.Upsert.route) }
            Self.record("SquareContracts2.Merchants.CustomAttributes.Delete.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.CustomAttributes.Delete.route) }
            Self.record("SquareContracts2.Merchants.List.route", expected: 2) { Benchmark.consume(SquareContracts2.Merchants.List.route) }
            Self.record("SquareContracts2.Merchants.Get.route", expected: 3) { Benchmark.consume(SquareContracts2.Merchants.Get.route) }
        }
    }
#endif

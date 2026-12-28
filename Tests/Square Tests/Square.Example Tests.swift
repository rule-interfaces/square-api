import Byte
import JSON
import Square
import Testing

@Suite struct `Square.Example Tests` {}

extension `Square.Example Tests` {
    static func roundTrips<Value: JSON.Coded & Equatable>(_ type: Value.Type, _ text: Swift::String) throws -> Bool {
        let sent = text.utf8.map { Byte($0) }
        let value = try Value.coder.parse(sent.span)
        var written: [UInt8] = []
        try Value.coder.serialize(value, into: &written)
        let again = written.map(Byte.init(bitPattern:))
        return try Value.coder.parse(again.span) == value
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 1 to 25 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.AcceptDisputeResponse.self,
                ##"{"dispute":{"amount_money":{"amount":2500,"currency":"USD"},"brand_dispute_id":"100000809947","card_brand":"VISA","created_at":"2022-06-29T18:45:22.265Z","disputed_payment":{"payment_id":"zhyh1ch64kRBrrlfVhwjCEjZWzNZY"},"due_at":"2022-07-13T00:00:00.000Z","id":"XDgyFu7yo1E2S5lQGGpYn","location_id":"L1HN3ZMQK64X9","reason":"NO_KNOWLEDGE","reported_at":"2022-06-29T00:00:00.000Z","state":"ACCEPTED","updated_at":"2022-07-07T19:14:42.650Z","version":2}}"##
            ),
            "AcceptDisputeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.AccumulateLoyaltyPointsResponse.self,
                ##"{"events":[{"accumulate_points":{"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","order_id":"RFZfrdtm3mhO1oGzf5Cx7fEMsmGZY","points":6},"created_at":"2020-05-08T21:41:12Z","id":"ee46aafd-1af6-3695-a385-276e2ef0be26","location_id":"P034NEENMD09F","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","source":"LOYALTY_API","type":"ACCUMULATE_POINTS"}]}"##
            ),
            "AccumulateLoyaltyPointsResponse"
        )
        #expect(try Self.roundTrips(Square.AddGroupToCustomerResponse.self, ##"{}"##), "AddGroupToCustomerResponse")
        #expect(
            try Self.roundTrips(
                Square.AdjustLoyaltyPointsResponse.self,
                ##"{"event":{"adjust_points":{"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","points":10,"reason":"Complimentary points"},"created_at":"2020-05-08T21:42:32Z","id":"613a6fca-8d67-39d0-bad2-3b4bc45c8637","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","source":"LOYALTY_API","type":"ADJUST_POINTS"}}"##
            ),
            "AdjustLoyaltyPointsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchChangeInventoryResponse.self,
                ##"{"counts":[{"calculated_at":"2016-11-16T22:28:01.223Z","catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","location_id":"C6W5YS5QM06F5","quantity":"53","state":"IN_STOCK"}],"errors":[]}"##
            ),
            "BatchChangeInventoryResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchDeleteCatalogObjectsResponse.self,
                ##"{"deleted_at":"2016-11-16T22:25:24.878Z","deleted_object_ids":["W62UWFY35CWMYGVWK6TWJDNI","AA27W3M2GGTF3H6AVPNB77CK"]}"##
            ),
            "BatchDeleteCatalogObjectsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchRetrieveCatalogObjectsResponse.self,
                ##"{"objects":[{"id":"W62UWFY35CWMYGVWK6TWJDNI","is_deleted":false,"item_data":{"categories":[{"id":"BJNQCF2FJ6S6UIDT65ABHLRX","ordinal":0}],"description":"Hot Leaf Juice","name":"Tea","tax_ids":["HURXQOOAIC4IZSI2BEXQRYFY"],"variations":[{"id":"2TZFAOHWGG7PAK2QEXWYPZSP","is_deleted":false,"item_variation_data":{"item_id":"W62UWFY35CWMYGVWK6TWJDNI","name":"Mug","ordinal":0,"price_money":{"amount":150,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878}]},"present_at_all_locations":true,"type":"ITEM","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878},{"id":"AA27W3M2GGTF3H6AVPNB77CK","is_deleted":false,"item_data":{"categories":[{"id":"BJNQCF2FJ6S6UIDT65ABHLRX","ordinal":0}],"description":"Hot Bean Juice","name":"Coffee","tax_ids":["HURXQOOAIC4IZSI2BEXQRYFY"],"variations":[{"id":"LBTYIHNHU52WOIHWT7SNRIYH","is_deleted":false,"item_variation_data":{"item_id":"AA27W3M2GGTF3H6AVPNB77CK","name":"Regular","ordinal":0,"price_money":{"amount":250,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878},{"id":"PKYIC7HGGKW5CYVSCVDEIMHY","is_deleted":false,"item_variation_data":{"item_id":"AA27W3M2GGTF3H6AVPNB77CK","name":"Large","ordinal":1,"price_money":{"amount":350,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878}]},"present_at_all_locations":true,"type":"ITEM","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878}],"related_objects":[{"category_data":{"name":"Beverages"},"id":"BJNQCF2FJ6S6UIDT65ABHLRX","is_deleted":false,"present_at_all_locations":true,"type":"CATEGORY","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878},{"id":"HURXQOOAIC4IZSI2BEXQRYFY","is_deleted":false,"present_at_all_locations":true,"tax_data":{"calculation_phase":"TAX_SUBTOTAL_PHASE","enabled":true,"inclusion_type":"ADDITIVE","name":"Sales Tax","percentage":"5.0"},"type":"TAX","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878}]}"##
            ),
            "BatchRetrieveCatalogObjectsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchRetrieveInventoryChangesResponse.self,
                ##"{"changes":[{"physical_count":{"catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","created_at":"2016-11-16T22:25:24.878Z","id":"46YDTW253DWGGK9HMAE6XCAO","location_id":"C6W5YS5QM06F5","occurred_at":"2016-11-16T22:24:49.028Z","quantity":"86","reference_id":"22c07cf4-5626-4224-89f9-691112019399","source":{"application_id":"416ff29c-86c4-4feb-b58c-9705f21f3ea0","name":"Square Point of Sale 4.37","product":"SQUARE_POS"},"state":"IN_STOCK","team_member_id":"LRK57NSQ5X7PUD05"},"type":"PHYSICAL_COUNT"}],"errors":[]}"##
            ),
            "BatchRetrieveInventoryChangesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchRetrieveInventoryCountsResponse.self,
                ##"{"counts":[{"calculated_at":"2016-11-16T22:28:01.223Z","catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","location_id":"59TNP9SA8VGDA","quantity":"79","state":"IN_STOCK"}],"errors":[]}"##
            ),
            "BatchRetrieveInventoryCountsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchRetrieveOrdersResponse.self,
                ##"{"orders":[{"id":"CAISEM82RcpmcFBM0TfOyiHV3es","line_items":[{"base_price_money":{"amount":1599,"currency":"USD"},"name":"Awesome product","quantity":"1","total_money":{"amount":1599,"currency":"USD"},"uid":"945986d1-9586-11e6-ad5a-28cfe92138cf"},{"base_price_money":{"amount":2000,"currency":"USD"},"name":"Another awesome product","quantity":"3","total_money":{"amount":6000,"currency":"USD"},"uid":"a8f4168c-9586-11e6-bdf0-28cfe92138cf"}],"location_id":"057P5VYJ4A5X1","reference_id":"my-order-001","total_money":{"amount":7599,"currency":"USD"}}]}"##
            ),
            "BatchRetrieveOrdersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BatchUpsertCatalogObjectsResponse.self,
                ##"{"id_mappings":[{"client_object_id":"#Tea","object_id":"67GA7XA2FWMRYY2VCONTYZJR"},{"client_object_id":"#Coffee","object_id":"MQ4TZKOG3SR2EQI3TWEK4AH7"},{"client_object_id":"#Beverages","object_id":"XCS4SCGN4WQYE2VU4U3TKXEH"},{"client_object_id":"#SalesTax","object_id":"HP5VNYPKZKTNCKZ2Z5NPUH6A"},{"client_object_id":"#Tea_Mug","object_id":"CAJBHUIQH7ONTSZI2KTVOUP6"},{"client_object_id":"#Coffee_Regular","object_id":"GY2GXJTVVPQAPW43GFRR3NG6"},{"client_object_id":"#Coffee_Large","object_id":"JE6VHPSRQL6IWSN26C36CJ7W"}],"objects":[{"created_at":"2023-11-30T19:24:35.4Z","id":"67GA7XA2FWMRYY2VCONTYZJR","is_deleted":false,"item_data":{"categories":[{"id":"XCS4SCGN4WQYE2VU4U3TKXEH","ordinal":-2251731094208512}],"description":"Hot Leaf Juice","description_html":"<p><strong>Hot</strong> Leaf Juice</p>","description_plaintext":"Hot Leaf Juice","is_archived":false,"is_taxable":true,"name":"Tea","product_type":"REGULAR","tax_ids":["HP5VNYPKZKTNCKZ2Z5NPUH6A"],"variations":[{"created_at":"2023-11-30T19:24:35.4Z","id":"CAJBHUIQH7ONTSZI2KTVOUP6","is_deleted":false,"item_variation_data":{"item_id":"67GA7XA2FWMRYY2VCONTYZJR","name":"Mug","ordinal":0,"price_money":{"amount":150,"currency":"USD"},"pricing_type":"FIXED_PRICING","sellable":true,"stockable":true},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400}]},"present_at_all_locations":true,"type":"ITEM","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400},{"created_at":"2023-11-30T19:24:35.4Z","id":"MQ4TZKOG3SR2EQI3TWEK4AH7","is_deleted":false,"item_data":{"categories":[{"id":"XCS4SCGN4WQYE2VU4U3TKXEH","ordinal":-2251662374731776}],"description":"Hot Bean Juice","description_html":"<p>Hot <em>Bean Juice</em></p>","description_plaintext":"Hot Bean Juice","is_archived":false,"is_taxable":true,"name":"Coffee","product_type":"REGULAR","tax_ids":["HP5VNYPKZKTNCKZ2Z5NPUH6A"],"variations":[{"created_at":"2023-11-30T19:24:35.4Z","id":"GY2GXJTVVPQAPW43GFRR3NG6","is_deleted":false,"item_variation_data":{"item_id":"MQ4TZKOG3SR2EQI3TWEK4AH7","name":"Regular","ordinal":0,"price_money":{"amount":250,"currency":"USD"},"pricing_type":"FIXED_PRICING","sellable":true,"stockable":true},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400},{"created_at":"2023-11-30T19:24:35.4Z","id":"JE6VHPSRQL6IWSN26C36CJ7W","is_deleted":false,"item_variation_data":{"item_id":"MQ4TZKOG3SR2EQI3TWEK4AH7","name":"Large","ordinal":1,"price_money":{"amount":350,"currency":"USD"},"pricing_type":"FIXED_PRICING","sellable":true,"stockable":true},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400}]},"present_at_all_locations":true,"type":"ITEM","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400},{"category_data":{"category_type":"REGULAR_CATEGORY","is_top_level":true,"name":"Beverages","online_visibility":true,"parent_category":{"ordinal":-2250837741010944}},"created_at":"2023-11-30T19:24:35.4Z","id":"XCS4SCGN4WQYE2VU4U3TKXEH","is_deleted":false,"present_at_all_locations":true,"type":"CATEGORY","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400},{"created_at":"2023-11-30T19:24:35.4Z","id":"HP5VNYPKZKTNCKZ2Z5NPUH6A","is_deleted":false,"present_at_all_locations":true,"tax_data":{"applies_to_custom_amounts":true,"calculation_phase":"TAX_SUBTOTAL_PHASE","enabled":true,"inclusion_type":"ADDITIVE","name":"Sales Tax","percentage":"5.0"},"type":"TAX","updated_at":"2023-11-30T19:24:35.4Z","version":1701372275400}]}"##
            ),
            "BatchUpsertCatalogObjectsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkCreateCustomersResponse.self,
                ##"{"responses":{"8bb76c4f-e35d-4c5b-90de-1194cd9179f4":{"customer":{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2024-03-23T20:21:54.859Z","creation_source":"THIRD_PARTY","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","id":"8DDA5NZVBZFGAX0V3HPF81HHE0","note":"a customer","phone_number":"+1-212-555-4240","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID","updated_at":"2024-03-23T20:21:54.859Z","version":0}},"d1689f23-b25d-4932-b2f0-aed00f5e2029":{"customer":{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 601","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2024-03-23T20:21:54.859Z","creation_source":"THIRD_PARTY","email_address":"Marie.Curie@example.com","family_name":"Curie","given_name":"Marie","id":"N18CPRVXR5214XPBBA6BZQWF3C","note":"another customer","phone_number":"+1-212-444-4240","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID","updated_at":"2024-03-23T20:21:54.859Z","version":0}}}}"##
            ),
            "BulkCreateCustomersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkCreateTeamMembersResponse.self,
                ##"{"team_members":{"idempotency-key-1":{"team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["GA2Y9HSJ8KRYT","YSGH2WBKG94QZ"]},"email_address":"joe_doe@gmail.com","family_name":"Doe","given_name":"Joe","id":"ywhG1qfIOoqsHfVRubFV","is_owner":false,"phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE"}},"idempotency-key-2":{"team_member":{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"email_address":"jane_smith@gmail.com","family_name":"Smith","given_name":"Jane","id":"IF_Ncrg7fHhCqxVI9T6R","is_owner":false,"phone_number":"+14159223334","reference_id":"reference_id_2","status":"ACTIVE"}}}}"##
            ),
            "BulkCreateTeamMembersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkCreateVendorsResponse.self,
                ##"{"47bb76a8-c9fb-4f33-9df8-25ce02ca4505":{"vendor":{"contacts":[{"email_address":"annie@annieshotsauce.com","id":"INV_VC_ABYYHBWT1TPL8MFH52PBMENPJ4","name":"Annie Thomas","phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Annie’s Hot Sauce","status":"ACTIVE","updated_at":"2022-03-16T10:21:54.859Z","version":1}},"responses":{"8fc6a5b0-9fe8-4b46-b46b-2ef95793abbe":{"vendor":{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Joe's Fresh Seafood","note":"a vendor","status":"ACTIVE","updated_at":"2022-03-16T10:21:54.859Z","version":0}}}}"##
            ),
            "BulkCreateVendorsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkDeleteBookingCustomAttributesResponse.self,
                ##"{"errors":[],"values":{"id1":{"booking_id":"N3NCVYY3WS27HF0HKANA3R9FP8","errors":[]},"id2":{"booking_id":"SY8EMWRNDN3TQDP2H4KS1QWMMM","errors":[]},"id3":{"booking_id":"SY8EMWRNDN3TQDP2H4KS1QWMMM","errors":[]}}}"##
            ),
            "BulkDeleteBookingCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkDeleteCustomersResponse.self,
                ##"{"responses":{"2GYD7WNXF7BJZW1PMGNXZ3Y8M8":{"errors":[{"category":"INVALID_REQUEST_ERROR","code":"NOT_FOUND","detail":"Customer with ID `2GYD7WNXF7BJZW1PMGNXZ3Y8M8` not found."}]},"8DDA5NZVBZFGAX0V3HPF81HHE0":{},"N18CPRVXR5214XPBBA6BZQWF3C":{}}}"##
            ),
            "BulkDeleteCustomersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkDeleteLocationCustomAttributesResponse.self,
                ##"{"values":{"id1":{"errors":[],"location_id":"L0TBCBTB7P8RQ"},"id2":{"errors":[],"location_id":"L9XMD04V3STJX"},"id3":{"errors":[],"location_id":"L0TBCBTB7P8RQ"}}}"##
            ),
            "BulkDeleteLocationCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkDeleteMerchantCustomAttributesResponse.self,
                ##"{"values":{"id1":{"errors":[],"merchant_id":"DM7VKY8Q63GNP"},"id2":{"errors":[],"merchant_id":"DM7VKY8Q63GNP"}}}"##
            ),
            "BulkDeleteMerchantCustomAttributesResponse"
        )
        #expect(try Self.roundTrips(Square.BulkDeleteOrderCustomAttributesResponse.self, ##"{"values":{"cover-count":{},"table-number":{}}}"##), "BulkDeleteOrderCustomAttributesResponse")
        #expect(
            try Self.roundTrips(
                Square.BulkPublishScheduledShiftsResponse.self,
                ##"{"responses":{"idp_key_1":{"scheduled_shift":{"created_at":"2019-02-25T03:11:00-05:00","draft_shift_details":{"end_at":"2019-03-25T13:18:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Don't forget to prep the vegetables","start_at":"2019-03-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"id":"K0YH4CV5462JB","published_shift_details":{"end_at":"2019-03-25T13:18:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Don't forget to prep the vegetables","start_at":"2019-03-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"updated_at":"2019-02-25T03:11:15-05:00","version":3}},"idp_key_2":{"errors":[{"category":"INVALID_REQUEST_ERROR","code":"INVALID_VALUE","detail":"Scheduled shift with id 'scheduled-shift-2' not found","field":"scheduled-shifts.scheduled-shift-2"}]}}}"##
            ),
            "BulkPublishScheduledShiftsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkRetrieveBookingsResponse.self,
                ##"{"bookings":{"sc3p3m7dvctfr1":{"booking":{"all_day":false,"appointment_segments":[{"any_team_member":false,"duration_minutes":60,"service_variation_id":"VG4FYBKK3UL6UITOEYQ6MFLS","service_variation_version":1641341724039,"team_member_id":"TMjiqI3PxyLMKr4k"}],"created_at":"2023-04-26T18:19:21Z","customer_id":"4TDWKN9E8165X8Z77MRS0VFMJM","id":"sc3p3m7dvctfr1","location_id":"LY6WNBPVM6VGV","start_at":"2023-05-01T14:00:00Z","status":"ACCEPTED","updated_at":"2023-04-26T18:19:21Z","version":0},"errors":[]},"tdegug1dvctdef":{"errors":[{"category":"INVALID_REQUEST_ERROR","code":"NOT_FOUND","detail":"Specified booking was not found.","field":"booking_id"}]},"tdegug1fqni3wh":{"booking":{"all_day":false,"appointment_segments":[{"any_team_member":false,"duration_minutes":60,"service_variation_id":"VG4FYBKK3UL6UITOEYQ6MFLS","service_variation_version":1641341724039,"team_member_id":"TMjiqI3PxyLMKr4k"}],"created_at":"2023-04-26T18:19:30Z","customer_id":"4TDWKN9E8165X8Z77MRS0VFMJM","id":"tdegug1fqni3wh","location_id":"LY6WNBPVM6VGV","start_at":"2023-05-02T14:00:00Z","status":"ACCEPTED","updated_at":"2023-04-26T18:19:30Z","version":0},"errors":[]}},"errors":[]}"##
            ),
            "BulkRetrieveBookingsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkRetrieveCustomersResponse.self,
                ##"{"responses":{"2GYD7WNXF7BJZW1PMGNXZ3Y8M8":{"errors":[{"category":"INVALID_REQUEST_ERROR","code":"NOT_FOUND","detail":"Customer with ID `2GYD7WNXF7BJZW1PMGNXZ3Y8M8` not found."}]},"8DDA5NZVBZFGAX0V3HPF81HHE0":{"customer":{"birthday":"1897-07-24","created_at":"2024-01-19T00:27:54.59Z","creation_source":"THIRD_PARTY","email_address":"New.Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","id":"8DDA5NZVBZFGAX0V3HPF81HHE0","note":"updated customer note","preferences":{"email_unsubscribed":false},"updated_at":"2024-01-19T00:38:06Z","version":3}},"N18CPRVXR5214XPBBA6BZQWF3C":{"customer":{"created_at":"2024-01-19T00:27:54.59Z","creation_source":"THIRD_PARTY","family_name":"Curie","given_name":"Marie","id":"N18CPRVXR5214XPBBA6BZQWF3C","preferences":{"email_unsubscribed":false},"updated_at":"2024-01-19T00:38:06Z","version":1}}}}"##
            ),
            "BulkRetrieveCustomersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkRetrieveTeamMemberBookingProfilesResponse.self,
                ##"{"errors":[],"team_member_booking_profiles":{"TMXUrsBWWcHTt79t":{"errors":[{"category":"INVALID_REQUEST_ERROR","code":"NOT_FOUND","detail":"Resource not found."}]},"TMaJcbiRqPIGZuS9":{"errors":[],"team_member_booking_profile":{"display_name":"Sandbox Staff 1","is_bookable":true,"team_member_id":"TMaJcbiRqPIGZuS9"}},"TMtdegug1fqni3wh":{"errors":[],"team_member_booking_profile":{"display_name":"Sandbox Staff 2","is_bookable":true,"team_member_id":"TMtdegug1fqni3wh"}}}}"##
            ),
            "BulkRetrieveTeamMemberBookingProfilesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkRetrieveVendorsResponse.self,
                ##"{"responses":{"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4":{"vendor":{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Joe's Fresh Seafood","note":"a vendor","status":"ACTIVE","updated_at":"2022-03-16T10:21:54.859Z","version":1}}}}"##
            ),
            "BulkRetrieveVendorsResponse"
        )
        #expect(try Self.roundTrips(Square.BulkSwapPlanResponse.self, ##"{"affected_subscriptions":12}"##), "BulkSwapPlanResponse")
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 26 to 50 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.BulkUpdateCustomersResponse.self,
                ##"{"responses":{"8DDA5NZVBZFGAX0V3HPF81HHE0":{"customer":{"birthday":"1897-07-24","created_at":"2024-01-19T00:27:54.59Z","creation_source":"THIRD_PARTY","email_address":"New.Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","id":"8DDA5NZVBZFGAX0V3HPF81HHE0","note":"updated customer note","preferences":{"email_unsubscribed":false},"updated_at":"2024-01-19T00:38:06Z","version":3}},"N18CPRVXR5214XPBBA6BZQWF3C":{"customer":{"created_at":"2024-01-19T00:27:54.59Z","creation_source":"THIRD_PARTY","family_name":"Curie","given_name":"Marie","id":"N18CPRVXR5214XPBBA6BZQWF3C","preferences":{"email_unsubscribed":false},"updated_at":"2024-01-19T00:38:06Z","version":1}}}}"##
            ),
            "BulkUpdateCustomersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpdateTeamMembersResponse.self,
                ##"{"team_members":{"AFMwA08kR-MIF-3Vs0OE":{"team_member":{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T18:14:00Z","email_address":"jane_smith@example.com","family_name":"Smith","given_name":"Jane","id":"AFMwA08kR-MIF-3Vs0OE","is_owner":false,"phone_number":"+14159223334","reference_id":"reference_id_2","status":"ACTIVE","updated_at":"2020-03-24T18:18:00Z"}},"fpgteZNMaf0qOK-a4t6P":{"team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["GA2Y9HSJ8KRYT","YSGH2WBKG94QZ"]},"created_at":"2020-03-24T18:14:00Z","email_address":"joe_doe@example.com","family_name":"Doe","given_name":"Joe","id":"fpgteZNMaf0qOK-a4t6P","is_owner":false,"phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE","updated_at":"2020-03-24T18:18:00Z"}}}}"##
            ),
            "BulkUpdateTeamMembersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpdateVendorsResponse.self,
                ##"{"responses":{"INV_V_FMCYHBWT1TPL8MFH52PBMEN92A":{"vendor":{"address":{"address_line_1":"202 Mill St","administrative_district_level_1":"NJ","country":"US","locality":"Moorestown","postal_code":"08057"},"contacts":[{"email_address":"annie@annieshotsauce.com","id":"INV_VC_ABYYHBWT1TPL8MFH52PBMENPJ4","name":"Annie Thomas","ordinal":0,"phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Annie’s Hot Sauce","status":"ACTIVE","updated_at":"2022-03-16T20:21:54.859Z","version":11}},"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4":{"vendor":{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","ordinal":0,"phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:10:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Joe's Fresh Seafood","note":"favorite vendor","status":"ACTIVE","updated_at":"2022-03-16T20:21:54.859Z","version":31}}}}"##
            ),
            "BulkUpdateVendorsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpsertBookingCustomAttributesResponse.self,
                ##"{"errors":[],"values":{"id1":{"booking_id":"N3NCVYY3WS27HF0HKANA3R9FP8","custom_attribute":{"created_at":"2022-11-16T23:14:47Z","key":"favoriteShampoo","updated_at":"2022-11-16T00:16:23Z","value":"Spring Fresh","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"errors":[]},"id2":{"booking_id":"SY8EMWRNDN3TQDP2H4KS1QWMMM","custom_attribute":{"created_at":"2022-11-16T00:16:20Z","key":"hasShoes","updated_at":"2022-11-16T00:16:23Z","value":false,"version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"errors":[]},"id3":{"booking_id":"SY8EMWRNDN3TQDP2H4KS1QWMMM","custom_attribute":{"created_at":"2022-11-16T00:16:20Z","key":"favoriteShampoo","updated_at":"2022-11-16T00:16:23Z","value":"Hydro-Cool","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"errors":[]},"id4":{"booking_id":"N3NCVYY3WS27HF0HKANA3R9FP8","custom_attribute":{"created_at":"2022-11-16T23:14:47Z","key":"partySize","updated_at":"2022-11-16T00:16:23Z","value":4,"version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"errors":[]},"id5":{"booking_id":"70548QG1HN43B05G0KCZ4MMC1G","custom_attribute":{"created_at":"2022-11-16T00:16:20Z","key":"celebrating","updated_at":"2022-11-16T00:16:23Z","value":"birthday","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"errors":[]}}}"##
            ),
            "BulkUpsertBookingCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpsertCustomerCustomAttributesResponse.self,
                ##"{"values":{"id1":{"custom_attribute":{"created_at":"2021-12-08T23:14:47Z","key":"favoritemovie","updated_at":"2021-12-09T00:16:23Z","value":"Dune","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"customer_id":"N3NCVYY3WS27HF0HKANA3R9FP8"},"id2":{"custom_attribute":{"created_at":"2021-12-09T00:16:20Z","key":"ownsmovie","updated_at":"2021-12-09T00:16:23Z","value":false,"version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"customer_id":"SY8EMWRNDN3TQDP2H4KS1QWMMM"},"id3":{"custom_attribute":{"created_at":"2021-12-09T00:16:20Z","key":"favoritemovie","updated_at":"2021-12-09T00:16:23Z","value":"Star Wars","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"customer_id":"SY8EMWRNDN3TQDP2H4KS1QWMMM"},"id4":{"custom_attribute":{"created_at":"2021-12-08T23:14:47Z","key":"square:a0f1505a-2aa1-490d-91a8-8d31ff181808","updated_at":"2021-12-09T00:16:23Z","value":"10.5","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"customer_id":"N3NCVYY3WS27HF0HKANA3R9FP8"},"id5":{"custom_attribute":{"created_at":"2021-12-09T00:16:20Z","key":"sq0ids-0evKIskIGaY45fCyNL66aw:backupemail","updated_at":"2021-12-09T00:16:23Z","value":"fake-email@squareup.com","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"customer_id":"70548QG1HN43B05G0KCZ4MMC1G"}}}"##
            ),
            "BulkUpsertCustomerCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpsertLocationCustomAttributesResponse.self,
                ##"{"values":{"id1":{"custom_attribute":{"created_at":"2023-01-09T19:02:58.647Z","key":"bestseller","updated_at":"2023-01-09T19:21:04.551Z","value":"hot cocoa","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"location_id":"L0TBCBTB7P8RQ"},"id2":{"custom_attribute":{"created_at":"2023-01-09T19:02:58.647Z","key":"bestseller","updated_at":"2023-01-09T19:21:04.551Z","value":"berry smoothie","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"location_id":"L9XMD04V3STJX"},"id3":{"custom_attribute":{"created_at":"2023-01-09T19:04:57.985Z","key":"phone-number","updated_at":"2023-01-09T19:21:04.563Z","value":"+12239903892","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"location_id":"L0TBCBTB7P8RQ"}}}"##
            ),
            "BulkUpsertLocationCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpsertMerchantCustomAttributesResponse.self,
                ##"{"values":{"id1":{"custom_attribute":{"created_at":"2023-05-06T19:02:58.647Z","key":"alternative_seller_name","updated_at":"2023-05-06T19:21:04.551Z","value":"Ultimate Sneaker Store","version":2,"visibility":"VISIBILITY_READ_ONLY"},"merchant_id":"DM7VKY8Q63GNP"},"id2":{"custom_attribute":{"created_at":"2023-05-06T19:02:58.647Z","key":"has_seen_tutorial","updated_at":"2023-05-06T19:21:04.551Z","value":true,"version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"merchant_id":"DM7VKY8Q63GNP"}}}"##
            ),
            "BulkUpsertMerchantCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.BulkUpsertOrderCustomAttributesResponse.self,
                ##"{"values":{"cover-count":{"custom_attribute":{"created_at":"2022-11-22T21:27:33.429Z","key":"cover-count","updated_at":"2022-11-22T21:28:35.721Z","value":"6","visibility":"VISIBILITY_READ_WRITE_VALUES"}},"table-number":{"custom_attribute":{"created_at":"2022-11-22T21:24:57.823Z","key":"table-number","updated_at":"2022-11-22T21:28:35.726Z","value":"11","visibility":"VISIBILITY_HIDDEN"}}}}"##
            ),
            "BulkUpsertOrderCustomAttributesResponse"
        )
        #expect(try Self.roundTrips(Square.CalculateLoyaltyPointsResponse.self, ##"{"points":6,"promotion_points":12}"##), "CalculateLoyaltyPointsResponse")
        #expect(
            try Self.roundTrips(
                Square.CalculateOrderResponse.self,
                ##"{"order":{"created_at":"2020-05-18T16:30:49.614Z","discounts":[{"applied_money":{"amount":550,"currency":"USD"},"name":"50% Off","percentage":"50","scope":"ORDER","type":"FIXED_PERCENTAGE","uid":"zGsRZP69aqSSR9lq9euSPB"}],"line_items":[{"applied_discounts":[{"applied_money":{"amount":250,"currency":"USD"},"discount_uid":"zGsRZP69aqSSR9lq9euSPB","uid":"9zr9S4dxvPAixvn0lpa1VC"}],"base_price_money":{"amount":500,"currency":"USD"},"gross_sales_money":{"amount":500,"currency":"USD"},"name":"Item 1","quantity":"1","total_discount_money":{"amount":250,"currency":"USD"},"total_money":{"amount":250,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"ULkg0tQTRK2bkU9fNv3IJD","variation_total_price_money":{"amount":500,"currency":"USD"}},{"applied_discounts":[{"applied_money":{"amount":300,"currency":"USD"},"discount_uid":"zGsRZP69aqSSR9lq9euSPB","uid":"qa8LwwZK82FgSEkQc2HYVC"}],"base_price_money":{"amount":300,"currency":"USD"},"gross_sales_money":{"amount":600,"currency":"USD"},"name":"Item 2","quantity":"2","total_discount_money":{"amount":300,"currency":"USD"},"total_money":{"amount":300,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"mumY8Nun4BC5aKe2yyx5a","variation_total_price_money":{"amount":600,"currency":"USD"}}],"location_id":"D7AVYMEAPJ3A3","net_amounts":{"discount_money":{"amount":550,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":0,"currency":"USD"},"tip_money":{"amount":0,"currency":"USD"},"total_money":{"amount":550,"currency":"USD"}},"state":"OPEN","total_discount_money":{"amount":550,"currency":"USD"},"total_money":{"amount":550,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"total_tip_money":{"amount":0,"currency":"USD"},"updated_at":"2020-05-18T16:30:49.614Z","version":1}}"##
            ),
            "CalculateOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelBookingResponse.self,
                ##"{"booking":{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"created_at":"2020-10-28T15:47:41Z","customer_id":"EX2QSVGTZN4K1E5QE1CBFNVQ8M","customer_note":"","id":"zkras0xv0xwswx","location_id":"LEQHH0YY8B42M","seller_note":"","start_at":"2020-11-26T13:00:00Z","status":"CANCELLED_BY_CUSTOMER","updated_at":"2020-10-28T15:49:25Z","version":1},"errors":[]}"##
            ),
            "CancelBookingResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelInvoiceResponse.self,
                ##"{"invoice":{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"created_at":"2020-06-18T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","reminders":[{"message":"Your invoice is due tomorrow","relative_scheduled_days":-1,"status":"PENDING","uid":"beebd363-e47f-4075-8785-c235aaa7df11"}],"request_type":"BALANCE","tipping_enabled":true,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"CANCELED","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2020-06-18T18:23:11Z","version":1}}"##
            ),
            "CancelInvoiceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelLoyaltyPromotionResponse.self,
                ##"{"loyalty_promotion":{"available_time":{"start_date":"2022-08-16","time_periods":["BEGIN:VEVENT\nDTSTART:20220816T160000\nDURATION:PT2H\nRRULE:FREQ=WEEKLY;BYDAY=TU\nEND:VEVENT"]},"canceled_at":"2022-08-17T12:42:49Z","created_at":"2022-08-16T08:38:54Z","id":"loypromo_f0f9b849-725e-378d-b810-511237e07b67","incentive":{"points_multiplier_data":{"multiplier":"3.000","points_multiplier":3},"type":"POINTS_MULTIPLIER"},"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","minimum_spend_amount_money":{"amount":2000,"currency":"USD"},"name":"Tuesday Happy Hour Promo","qualifying_category_ids":["XTQPYLR3IIU9C44VRCB3XD12"],"status":"CANCELED","trigger_limit":{"interval":"DAY","times":1},"updated_at":"2022-08-17T12:42:49Z"}}"##
            ),
            "CancelLoyaltyPromotionResponse"
        )
        #expect(try Self.roundTrips(Square.CancelPaymentByIdempotencyKeyResponse.self, ##"{}"##), "CancelPaymentByIdempotencyKeyResponse")
        #expect(
            try Self.roundTrips(
                Square.CancelPaymentResponse.self,
                ##"{"payment":{"amount_money":{"amount":1000,"currency":"USD"},"application_details":{"application_id":"sq0ids-TcgftTEtKxJTRF1lCFJ9TA","square_product":"ECOMMERCE_API"},"approved_money":{"amount":1000,"currency":"USD"},"card_details":{"auth_result_code":"68aLBM","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":11,"exp_year":2022,"fingerprint":"sq-1-Hxim77tbdcbGejOejnoAklBVJed2YFLTmirfl8Q5XZzObTc8qY_U8RkwzoNL8dCEcQ","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2021-10-13T20:26:44.364Z","voided_at":"2021-10-13T20:31:21.597Z"},"cvv_status":"CVV_ACCEPTED","entry_method":"ON_FILE","statement_description":"SQ *EXAMPLE TEST GOSQ.C","status":"VOIDED"},"created_at":"2021-10-13T20:26:44.191Z","customer_id":"W92WH6P11H4Z77CTET0RNTGFW8","delay_action":"CANCEL","delay_duration":"PT168H","delayed_until":"2021-10-20T20:26:44.191Z","id":"1QjqpBVyrI9S4H9sTGDWU9JeiWdZY","location_id":"L88917AVBK2S5","note":"Example Note","order_id":"nUSN9TdxpiK3SrQg3wzmf6r8LP9YY","risk_evaluation":{"created_at":"2021-10-13T20:26:45.271Z","risk_level":"NORMAL"},"source_type":"CARD","status":"CANCELED","tip_money":{"amount":100,"currency":"USD"},"total_money":{"amount":1100,"currency":"USD"},"updated_at":"2021-10-13T20:31:21.597Z","version_token":"N8AGYgEjCiY9Q57Jw7aVHEpBq8bzGCDCQMRX8Vs56N06o"}}"##
            ),
            "CancelPaymentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelSubscriptionResponse.self,
                ##"{"subscription":{"canceled_date":"2023-06-05","card_id":"ccof:qy5x8hHGYsgLrp4Q4GB","created_at":"2022-01-19T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"910afd30-464a-4e00-a8d8-2296e","invoice_ids":["inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","inv:0-ChrcX_i3sNmfsHTGKhI4Wg2mceA"],"location_id":"S8GWD5R9QB376","paid_until_date":"2023-12-31","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","source":{"name":"My Application"},"start_date":"2022-01-19","status":"ACTIVE","timezone":"America/Los_Angeles","version":3}}"##
            ),
            "CancelSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelTerminalActionResponse.self,
                ##"{"action":{"app_id":"APP_ID","cancel_reason":"SELLER_CANCELED","created_at":"2021-07-28T23:22:07.476Z","deadline_duration":"PT5M","device_id":"DEVICE_ID","id":"termapia:jveJIAkkAjILHkdCE","location_id":"LOCATION_ID","save_card_options":{"customer_id":"CUSTOMER_ID","reference_id":"user-id-1"},"status":"CANCELED","type":"SAVE_CARD","updated_at":"2021-07-28T23:22:29.511Z"}}"##
            ),
            "CancelTerminalActionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelTerminalCheckoutResponse.self,
                ##"{"checkout":{"amount_money":{"amount":123,"currency":"USD"},"app_id":"APP_ID","cancel_reason":"SELLER_CANCELED","created_at":"2020-03-16T15:31:19.934Z","deadline_duration":"PT5M","device_options":{"device_id":"dbb5d83a-7838-11ea-bc55-0242ac130003","skip_receipt_screen":true,"tip_settings":{"allow_tipping":true}},"id":"S1yDlPQx7slqO","location_id":"LOCATION_ID","reference_id":"id36815","status":"CANCELED","updated_at":"2020-03-16T15:31:45.787Z"}}"##
            ),
            "CancelTerminalCheckoutResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelTerminalRefundResponse.self,
                ##"{"refund":{"amount_money":{"amount":100,"currency":"CAD"},"app_id":"sandbox-sq0idb-c2OuYt13YaCAeJq_2cd8OQ","cancel_reason":"SELLER_CANCELED","card":{"bin":"411111","card_brand":"INTERAC","card_type":"CREDIT","exp_month":1,"exp_year":2022,"fingerprint":"sq-1-B1fP9MNNmZgVVaPKRND6oDKYbz25S2cTvg9Mzwg3RMTK1zT1PiGRT-AE3nTA8vSmmw","last_4":"1111"},"created_at":"2020-10-21T22:47:23.241Z","deadline_duration":"PT5M","device_id":"42690809-faa2-4701-a24b-19d3d34c9aaa","id":"g6ycb6HD-5O5OvgkcNUhl7JBuINflcjKqUzXZY","location_id":"76C9W6K8CNNQ5","order_id":"kcuKDKreRaI4gF4TjmEgZjHk8Z7YY","payment_id":"5O5OvgkcNUhl7JBuINflcjKqUzXZY","reason":"reason","status":"CANCELED","updated_at":"2020-10-21T22:47:30.096Z"}}"##
            ),
            "CancelTerminalRefundResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CancelTransferOrderResponse.self,
                ##"{"transfer_order":{"completed_at":"2025-01-15T10:45:00Z","created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-09T05:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"5","quantity_damaged":"0","quantity_ordered":"5","quantity_pending":"0","quantity_received":"0","uid":"1"},{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_002","quantity_canceled":"3","quantity_damaged":"0","quantity_ordered":"3","quantity_pending":"0","quantity_received":"0","uid":"2"}],"notes":"Example transfer order for inventory redistribution between locations","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"CANCELED","tracking_number":"TRACK123456789","updated_at":"2025-01-15T10:45:00Z","version":1753117461842}}"##
            ),
            "CancelTransferOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CatalogInfoResponse.self,
                ##"{"limits":{"batch_delete_max_object_ids":200,"batch_retrieve_max_object_ids":1000,"batch_upsert_max_objects_per_batch":1000,"batch_upsert_max_total_objects":10000,"search_max_page_limit":1000,"update_item_modifier_lists_max_item_ids":1000,"update_item_modifier_lists_max_modifier_lists_to_disable":1000,"update_item_modifier_lists_max_modifier_lists_to_enable":1000,"update_item_taxes_max_item_ids":1000,"update_item_taxes_max_taxes_to_disable":1000,"update_item_taxes_max_taxes_to_enable":1000}}"##
            ),
            "CatalogInfoResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ChangeBillingAnchorDateResponse.self,
                ##"{"actions":[{"effective_date":"2023-11-01","id":"f0a1dfdc-675b-3a14-a640-99f7ac1cee83","monthly_billing_anchor_date":1,"type":"CHANGE_BILLING_ANCHOR_DATE"}],"subscription":{"created_at":"2023-06-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"9ba40961-995a-4a3d-8c53-048c40cafc13","location_id":"S8GWD5R9QB376","monthly_billing_anchor_date":20,"phases":[{"order_template_id":"E6oBY5WfQ2eN4pkYZwq4ka6n7KeZY","ordinal":0,"plan_phase_uid":"C66BKH3ASTDYGJJCEZXQQSS7","uid":"98d6f53b-40e1-4714-8827-032fd923be25"}],"plan_variation_id":"FQ7CDXXWSLUJRPM3GFJSJGZ7","price_override_money":{"amount":2000,"currency":"USD"},"source":{"name":"My Application"},"status":"ACTIVE","timezone":"America/Los_Angeles","version":3}}"##
            ),
            "ChangeBillingAnchorDateResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CloneOrderResponse.self,
                ##"{"order":{"created_at":"2020-01-17T20:47:53.293Z","discounts":[{"applied_money":{"amount":30,"currency":"USD"},"catalog_object_id":"DB7L55ZH2BGWI4H23ULIWOQ7","name":"Membership Discount","percentage":"0.5","scope":"ORDER","type":"FIXED_PERCENTAGE","uid":"membership-discount"},{"applied_money":{"amount":303,"currency":"USD"},"name":"Labor Day Sale","percentage":"5","scope":"ORDER","type":"FIXED_PERCENTAGE","uid":"labor-day-sale"},{"amount_money":{"amount":100,"currency":"USD"},"applied_money":{"amount":100,"currency":"USD"},"name":"Sale - $1.00 off","scope":"LINE_ITEM","type":"FIXED_AMOUNT","uid":"one-dollar-off"}],"id":"CAISENgvlJ6jLWAzERDzjyHVybY","line_items":[{"applied_discounts":[{"applied_money":{"amount":8,"currency":"USD"},"discount_uid":"membership-discount","uid":"jWdgP1TpHPFBuVrz81mXVC"},{"applied_money":{"amount":79,"currency":"USD"},"discount_uid":"labor-day-sale","uid":"jnZOjjVY57eRcQAVgEwFuC"}],"applied_taxes":[{"applied_money":{"amount":136,"currency":"USD"},"tax_uid":"state-sales-tax","uid":"aKG87ArnDpvMLSZJHxWUl"}],"base_price_money":{"amount":1599,"currency":"USD"},"gross_sales_money":{"amount":1599,"currency":"USD"},"name":"New York Strip Steak","quantity":"1","total_discount_money":{"amount":87,"currency":"USD"},"total_money":{"amount":1648,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":136,"currency":"USD"},"uid":"8uSwfzvUImn3IRrvciqlXC","variation_total_price_money":{"amount":1599,"currency":"USD"}},{"applied_discounts":[{"applied_money":{"amount":22,"currency":"USD"},"discount_uid":"membership-discount","uid":"nUXvdsIItfKko0dbYtY58C"},{"applied_money":{"amount":224,"currency":"USD"},"discount_uid":"labor-day-sale","uid":"qSdkOOOernlVQqsJ94SPjB"},{"applied_money":{"amount":100,"currency":"USD"},"discount_uid":"one-dollar-off","uid":"y7bVl4njrWAnfDwmz19izB"}],"applied_taxes":[{"applied_money":{"amount":374,"currency":"USD"},"tax_uid":"state-sales-tax","uid":"v1dAgrfUVUPTnVTf9sRPz"}],"base_price_money":{"amount":2200,"currency":"USD"},"catalog_object_id":"BEMYCSMIJL46OCDV4KYIKXIB","gross_sales_money":{"amount":4500,"currency":"USD"},"modifiers":[{"base_price_money":{"amount":50,"currency":"USD"},"catalog_object_id":"CHQX7Y4KY6N5KINJKZCFURPZ","name":"Well","total_price_money":{"amount":100,"currency":"USD"},"uid":"Lo3qMMckDluu9Qsb58d4CC"}],"name":"New York Steak","quantity":"2","total_discount_money":{"amount":346,"currency":"USD"},"total_money":{"amount":4528,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":374,"currency":"USD"},"uid":"v8ZuEXpOJpb0bazLuvrLDB","variation_name":"Larger","variation_total_price_money":{"amount":4400,"currency":"USD"}}],"location_id":"057P5VYJ4A5X1","net_amounts":{"discount_money":{"amount":433,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":510,"currency":"USD"},"tip_money":{"amount":0,"currency":"USD"},"total_money":{"amount":6176,"currency":"USD"}},"reference_id":"my-order-001","source":{"name":"My App"},"state":"DRAFT","taxes":[{"applied_money":{"amount":510,"currency":"USD"},"name":"State Sales Tax","percentage":"9","scope":"ORDER","type":"ADDITIVE","uid":"state-sales-tax"}],"total_discount_money":{"amount":433,"currency":"USD"},"total_money":{"amount":6176,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":510,"currency":"USD"},"total_tip_money":{"amount":0,"currency":"USD"},"updated_at":"2020-01-17T20:47:53.293Z","version":1}}"##
            ),
            "CloneOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CompletePaymentResponse.self,
                ##"{"payment":{"amount_money":{"amount":555,"currency":"USD"},"application_details":{"application_id":"sq0ids-Pw67AZAlLVB7hsRmwlJPuA","square_product":"VIRTUAL_TERMINAL"},"approved_money":{"amount":555,"currency":"USD"},"card_details":{"auth_result_code":"2Nkw7q","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":11,"exp_year":2022,"fingerprint":"sq-1-Hxim77tbdcbGejOejnoAklBVJed2YFLTmirfl8Q5XZzObTc8qY_U8RkwzoNL8dCEcQ","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2021-10-13T19:34:33.680Z","captured_at":"2021-10-13T19:34:34.340Z"},"cvv_status":"CVV_ACCEPTED","entry_method":"KEYED","statement_description":"SQ *EXAMPLE TEST GOSQ.C","status":"CAPTURED"},"created_at":"2021-10-13T19:34:33.524Z","delay_action":"CANCEL","delay_duration":"PT168H","delayed_until":"2021-10-20T19:34:33.524Z","employee_id":"TMoK_ogh6rH1o4dV","id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","location_id":"L88917AVBK2S5","note":"Test Note","order_id":"d7eKah653Z579f3gVtjlxpSlmUcZY","processing_fee":[{"amount_money":{"amount":34,"currency":"USD"},"effective_at":"2021-10-13T21:34:35.000Z","type":"INITIAL"}],"receipt_number":"bP9m","receipt_url":"https://squareup.com/receipt/preview/bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","source_type":"CARD","status":"COMPLETED","team_member_id":"TMoK_ogh6rH1o4dV","total_money":{"amount":555,"currency":"USD"},"updated_at":"2021-10-13T19:34:34.339Z","version_token":"56pRkL3slrzet2iQrTp9n0bdJVYTB9YEWdTNjQfZOPV6o"}}"##
            ),
            "CompletePaymentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateBankAccountResponse.self,
                ##"{"bank_account":{"account_number_suffix":"000","account_type":"CHECKING","bank_name":"Citizens Bank","country":"US","creditable":true,"currency":"USD","customer_id":"HM3B2D5JKGZ69359BTEHXM2V8M","debitable":true,"fingerprint":"sq-1-mO3XNctJpTLL8uYowOWpioS8nQyTc838gcBo90254XonoEJ_c7Uw6yqL6qihFNY8fA","holder_name":"Nicola Snow","id":"bact:OxfBTiXgByaXds1K4GB","primary_bank_identification_number":"011401533","status":"VERIFIED","version":2}}"##
            ),
            "CreateBankAccountResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 51 to 75 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.CreateBookingCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-11-16T15:27:30Z","description":"The favorite shampoo of the customer.","key":"favoriteShampoo","name":"Favorite Shampoo","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-11-16T15:27:30Z","version":1,"visibility":"VISIBILITY_HIDDEN"},"errors":[]}"##
            ),
            "CreateBookingCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateBookingResponse.self,
                ##"{"booking":{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"created_at":"2020-10-28T15:47:41Z","customer_id":"EX2QSVGTZN4K1E5QE1CBFNVQ8M","customer_note":"","id":"zkras0xv0xwswx","location_id":"LEQHH0YY8B42M","seller_note":"","start_at":"2020-11-26T13:00:00Z","status":"ACCEPTED","updated_at":"2020-10-28T15:47:41Z","version":0},"errors":[]}"##
            ),
            "CreateBookingResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateBreakTypeResponse.self,
                ##"{"break_type":{"break_name":"Lunch Break","created_at":"2019-02-26T22:42:54Z","expected_duration":"PT30M","id":"49SSVDJG76WF3","is_paid":true,"location_id":"CGJN03P1D08GF","updated_at":"2019-02-26T22:42:54Z","version":1}}"##
            ),
            "CreateBreakTypeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCardResponse.self,
                ##"{"card":{"billing_address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"bin":"411111","card_brand":"VISA","card_type":"CREDIT","cardholder_name":"Amelia Earhart","customer_id":"VDKXEEKPJN48QDG3BGGFAK05P8","enabled":true,"exp_month":11,"exp_year":2022,"fingerprint":"ex-p-cs80EK9Flz7LsCMv-szbptQ_ssAGrhemzSTsPFgt9nzyE6t7okiLIQc-qw_quqKX4Q","hsa_fsa":false,"id":"ccof:uIbfJXhXETSP197M3GB","last_4":"1111","merchant_id":"6SSW7HV8K2ST5","prepaid_type":"NOT_PREPAID","reference_id":"user-id-1","version":1}}"##
            ),
            "CreateCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCatalogImageResponse.self,
                ##"{"image":{"id":"KQLFFHA6K6J3YQAQAWDQAL57","image_data":{"caption":"A picture of a cup of coffee","url":"https://..."},"type":"IMAGE"}}"##
            ),
            "CreateCatalogImageResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCheckoutResponse.self,
                ##"{"checkout":{"additional_recipients":[{"amount_money":{"amount":60,"currency":"USD"},"description":"Application fees","location_id":"057P5VYJ4A5X1"}],"ask_for_shipping_address":true,"checkout_page_url":"https://connect.squareup.com/v2/checkout?c=CAISEHGimXh-C3RIT4og1a6u1qw&l=CYTKRM7R7JMV8","created_at":"2017-06-16T22:25:35Z","id":"CAISEHGimXh-C3RIT4og1a6u1qw","merchant_support_email":"merchant+support@website.com","order":{"customer_id":"customer_id","discounts":[{"amount_money":{"amount":100,"currency":"USD"},"applied_money":{"amount":100,"currency":"USD"},"scope":"LINE_ITEM","type":"FIXED_AMOUNT","uid":"56ae1696-z1e3-9328-af6d-f1e04d947gd4"}],"line_items":[{"applied_discounts":[{"applied_money":{"amount":100,"currency":"USD"},"discount_uid":"56ae1696-z1e3-9328-af6d-f1e04d947gd4"}],"applied_taxes":[{"applied_money":{"amount":103,"currency":"USD"},"tax_uid":"38ze1696-z1e3-5628-af6d-f1e04d947fg3"}],"base_price_money":{"amount":1500,"currency":"USD"},"name":"Printed T Shirt","quantity":"2","total_discount_money":{"amount":100,"currency":"USD"},"total_money":{"amount":1503,"currency":"USD"},"total_tax_money":{"amount":103,"currency":"USD"}},{"base_price_money":{"amount":2500,"currency":"USD"},"name":"Slim Jeans","quantity":"1","total_money":{"amount":2500,"currency":"USD"}},{"base_price_money":{"amount":3500,"currency":"USD"},"name":"Woven Sweater","quantity":"3","total_money":{"amount":10500,"currency":"USD"}}],"location_id":"location_id","reference_id":"reference_id","taxes":[{"percentage":"7.75","scope":"LINE_ITEM","type":"INCLUSIVE","uid":"38ze1696-z1e3-5628-af6d-f1e04d947fg3"}],"total_discount_money":{"amount":100,"currency":"USD"},"total_money":{"amount":14503,"currency":"USD"},"total_tax_money":{"amount":103,"currency":"USD"}},"pre_populate_buyer_email":"example@email.com","pre_populate_shipping_address":{"address_line_1":"1455 Market St.","address_line_2":"Suite 600","administrative_district_level_1":"CA","country":"US","first_name":"Jane","last_name":"Doe","locality":"San Francisco","postal_code":"94103"},"redirect_url":"https://merchant.website.com/order-confirm","version":1}}"##
            ),
            "CreateCheckoutResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCustomerCardResponse.self,
                ##"{"card":{"billing_address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"card_brand":"VISA","cardholder_name":"Amelia Earhart","exp_month":11,"exp_year":2018,"id":"icard-card_id","last_4":"1111"}}"##
            ),
            "CreateCustomerCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCustomerCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-04-26T15:27:30Z","description":"The favorite movie of the customer.","key":"favoritemovie","name":"Favorite Movie","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-04-26T15:27:30Z","version":1,"visibility":"VISIBILITY_HIDDEN"}}"##
            ),
            "CreateCustomerCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCustomerGroupResponse.self,
                ##"{"group":{"created_at":"2020-04-13T21:54:57.863Z","id":"2TAT3CMH4Q0A9M87XJZED0WMR3","name":"Loyal Customers","updated_at":"2020-04-13T21:54:58Z"}}"##
            ),
            "CreateCustomerGroupResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateCustomerResponse.self,
                ##"{"customer":{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2016-03-23T20:21:54.859Z","creation_source":"THIRD_PARTY","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","note":"a customer","phone_number":"+1-212-555-4240","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID","updated_at":"2016-03-23T20:21:54.859Z","version":0}}"##
            ),
            "CreateCustomerResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateDeviceCodeResponse.self,
                ##"{"device_code":{"code":"EBCARJ","created_at":"2020-02-06T18:44:33.000Z","id":"B3Z6NAMYQSMTM","location_id":"B5E4484SHHNYH","name":"Counter 1","pair_by":"2020-02-06T18:49:33.000Z","product_type":"TERMINAL_API","status":"UNPAIRED","status_changed_at":"2020-02-06T18:44:33.000Z"}}"##
            ),
            "CreateDeviceCodeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateDisputeEvidenceFileResponse.self,
                ##"{"evidence":{"dispute_id":"bVTprrwk0gygTLZ96VX1oB","evidence_file":{"filename":"customer-interaction.jpg","filetype":"image/jpeg"},"id":"TOomLInj6iWmP3N8qfCXrB","uploaded_at":"2022-05-18T16:01:10.000Z"}}"##
            ),
            "CreateDisputeEvidenceFileResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateDisputeEvidenceTextResponse.self,
                ##"{"evidence":{"dispute_id":"bVTprrwk0gygTLZ96VX1oB","evidence_text":"The customer purchased the item twice, on April 11 and April 28.","evidence_type":"REBUTTAL_EXPLANATION","id":"TOomLInj6iWmP3N8qfCXrB","uploaded_at":"2022-05-18T16:01:10.000Z"}}"##
            ),
            "CreateDisputeEvidenceTextResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateGiftCardActivityResponse.self,
                ##"{"gift_card_activity":{"activate_activity_details":{"amount_money":{"amount":1000,"currency":"USD"},"line_item_uid":"eIWl7X0nMuO9Ewbh0ChIx","order_id":"jJNGHm4gLI6XkFbwtiSLqK72KkAZY"},"created_at":"2021-05-20T22:26:54.000Z","gift_card_balance_money":{"amount":1000,"currency":"USD"},"gift_card_gan":"7783320002929081","gift_card_id":"gftc:6d55a72470d940c6ba09c0ab8ad08d20","id":"gcact_c8f8cbf1f24b448d8ecf39ed03f97864","location_id":"81FN9BNFZTKS4","type":"ACTIVATE"}}"##
            ),
            "CreateGiftCardActivityResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateGiftCardResponse.self,
                ##"{"gift_card":{"balance_money":{"amount":0,"currency":"USD"},"created_at":"2021-05-20T22:26:54.000Z","gan":"7783320006753271","gan_source":"SQUARE","id":"gftc:6cbacbb64cf54e2ca9f573d619038059","state":"PENDING","type":"DIGITAL"}}"##
            ),
            "CreateGiftCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateInventoryAdjustmentReasonResponse.self,
                ##"{"adjustment_reason":{"created_at":"2026-07-15T18:24:31.000Z","direction":"DECREASE","id":{"custom_reason_id":"R5BX3PDCZ6EXAMPLE","type":"CUSTOM"},"is_deleted":false,"name":"Donated to charity","updated_at":"2026-07-15T18:24:31.000Z"},"errors":[]}"##
            ),
            "CreateInventoryAdjustmentReasonResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateInvoiceAttachmentResponse.self,
                ##"{"attachment":{"description":"Service contract","filename":"file.jpg","filesize":102705,"hash":"273ee02cb6f5f8a3a8ca23604930dd53","id":"inva:0-3bB9ZuDHiziThQhuC4fwWt","mime_type":"image/jpeg","uploaded_at":"2023-02-03T20:28:14Z"}}"##
            ),
            "CreateInvoiceAttachmentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateInvoiceResponse.self,
                ##"{"invoice":{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"created_at":"2020-06-18T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","reminders":[{"message":"Your invoice is due tomorrow","relative_scheduled_days":-1,"status":"PENDING","uid":"beebd363-e47f-4075-8785-c235aaa7df11"}],"request_type":"BALANCE","tipping_enabled":true,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"DRAFT","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2020-06-18T17:45:13Z","version":0}}"##
            ),
            "CreateInvoiceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateJobResponse.self,
                ##"{"job":{"created_at":"2021-06-11T22:55:45Z","id":"1yJlHapkseYnNPETIU1B","is_tip_eligible":true,"title":"Cashier","updated_at":"2021-06-11T22:55:45Z","version":1}}"##
            ),
            "CreateJobResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateLocationCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-12-02T19:06:36.559Z","description":"Bestselling item at location","key":"bestseller","name":"Bestseller","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-12-02T19:06:36.559Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "CreateLocationCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateLocationResponse.self,
                ##"{"location":{"address":{"address_line_1":"1234 Peachtree St. NE","administrative_district_level_1":"GA","locality":"Atlanta","postal_code":"30309"},"business_name":"Jet Fuel Coffee","capabilities":["CREDIT_CARD_PROCESSING"],"coordinates":{"latitude":33.7889,"longitude":-84.3841},"country":"US","created_at":"2022-02-19T17:58:25Z","currency":"USD","description":"Midtown Atlanta store","id":"3Z4V4WHQK64X9","language_code":"en-US","mcc":"7299","merchant_id":"3MYCJG5GVYQ8Q","name":"Midtown","status":"ACTIVE","timezone":"America/New_York","type":"PHYSICAL"}}"##
            ),
            "CreateLocationResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateLoyaltyAccountResponse.self,
                ##"{"loyalty_account":{"balance":0,"created_at":"2020-05-08T21:44:32Z","customer_id":"QPTXM8PQNX3Q726ZYHPMNP46XC","id":"79b807d2-d786-46a9-933b-918028d7a8c5","lifetime_points":0,"mapping":{"created_at":"2020-05-08T21:44:32Z","id":"66aaab3f-da99-49ed-8b19-b87f851c844f","phone_number":"+14155551234"},"program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","updated_at":"2020-05-08T21:44:32Z"}}"##
            ),
            "CreateLoyaltyAccountResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateLoyaltyPromotionResponse.self,
                ##"{"loyalty_promotion":{"available_time":{"start_date":"2022-08-16","time_periods":["BEGIN:VEVENT\nDTSTART:20220816T160000\nDURATION:PT2H\nRRULE:FREQ=WEEKLY;BYDAY=TU\nEND:VEVENT"]},"created_at":"2022-08-16T08:38:54Z","id":"loypromo_f0f9b849-725e-378d-b810-511237e07b67","incentive":{"points_multiplier_data":{"multiplier":"3.000","points_multiplier":3},"type":"POINTS_MULTIPLIER"},"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","minimum_spend_amount_money":{"amount":2000,"currency":"USD"},"name":"Tuesday Happy Hour Promo","qualifying_category_ids":["XTQPYLR3IIU9C44VRCB3XD12"],"status":"ACTIVE","trigger_limit":{"interval":"DAY","times":1},"updated_at":"2022-08-16T08:38:54Z"}}"##
            ),
            "CreateLoyaltyPromotionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateLoyaltyRewardResponse.self,
                ##"{"reward":{"created_at":"2020-05-01T21:49:54Z","id":"a8f43ebe-2ad6-3001-bdd5-7d7c2da08943","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","order_id":"RFZfrdtm3mhO1oGzf5Cx7fEMsmGZY","points":10,"reward_tier_id":"e1b39225-9da5-43d1-a5db-782cdd8ad94f","status":"ISSUED","updated_at":"2020-05-01T21:49:54Z"}}"##
            ),
            "CreateLoyaltyRewardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateMerchantCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2023-05-05T19:06:36.559Z","description":"This is the other name this merchant goes by.","key":"alternative_seller_name","name":"Alternative Merchant Name","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2023-05-05T19:06:36.559Z","version":1,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "CreateMerchantCustomAttributeDefinitionResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 76 to 100 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.CreateOrderCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-10-06T16:53:23.141Z","description":"The number of people seated at a table","key":"cover-count","name":"Cover count","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-10-06T16:53:23.141Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "CreateOrderCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateOrderRequest.self,
                ##"{"idempotency_key":"8193148c-9586-11e6-99f9-28cfe92138cf","order":{"discounts":[{"name":"Labor Day Sale","percentage":"5","scope":"ORDER","uid":"labor-day-sale"},{"catalog_object_id":"DB7L55ZH2BGWI4H23ULIWOQ7","scope":"ORDER","uid":"membership-discount"},{"amount_money":{"amount":100,"currency":"USD"},"name":"Sale - $1.00 off","scope":"LINE_ITEM","uid":"one-dollar-off"}],"line_items":[{"base_price_money":{"amount":1599,"currency":"USD"},"name":"New York Strip Steak","quantity":"1"},{"applied_discounts":[{"discount_uid":"one-dollar-off"}],"catalog_object_id":"BEMYCSMIJL46OCDV4KYIKXIB","modifiers":[{"catalog_object_id":"CHQX7Y4KY6N5KINJKZCFURPZ"}],"quantity":"2"}],"location_id":"057P5VYJ4A5X1","reference_id":"my-order-001","taxes":[{"name":"State Sales Tax","percentage":"9","scope":"ORDER","uid":"state-sales-tax"}]}}"##
            ),
            "CreateOrderRequest"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateOrderResponse.self,
                ##"{"order":{"created_at":"2020-01-17T20:47:53.293Z","discounts":[{"applied_money":{"amount":30,"currency":"USD"},"catalog_object_id":"DB7L55ZH2BGWI4H23ULIWOQ7","name":"Membership Discount","percentage":"0.5","scope":"ORDER","type":"FIXED_PERCENTAGE","uid":"membership-discount"},{"applied_money":{"amount":303,"currency":"USD"},"name":"Labor Day Sale","percentage":"5","scope":"ORDER","type":"FIXED_PERCENTAGE","uid":"labor-day-sale"},{"amount_money":{"amount":100,"currency":"USD"},"applied_money":{"amount":100,"currency":"USD"},"name":"Sale - $1.00 off","scope":"LINE_ITEM","type":"FIXED_AMOUNT","uid":"one-dollar-off"}],"id":"CAISENgvlJ6jLWAzERDzjyHVybY","line_items":[{"applied_discounts":[{"applied_money":{"amount":8,"currency":"USD"},"discount_uid":"membership-discount","uid":"jWdgP1TpHPFBuVrz81mXVC"},{"applied_money":{"amount":79,"currency":"USD"},"discount_uid":"labor-day-sale","uid":"jnZOjjVY57eRcQAVgEwFuC"}],"applied_taxes":[{"applied_money":{"amount":136,"currency":"USD"},"tax_uid":"state-sales-tax","uid":"aKG87ArnDpvMLSZJHxWUl"}],"base_price_money":{"amount":1599,"currency":"USD"},"gross_sales_money":{"amount":1599,"currency":"USD"},"name":"New York Strip Steak","quantity":"1","total_discount_money":{"amount":87,"currency":"USD"},"total_money":{"amount":1648,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":136,"currency":"USD"},"uid":"8uSwfzvUImn3IRrvciqlXC","variation_total_price_money":{"amount":1599,"currency":"USD"}},{"applied_discounts":[{"applied_money":{"amount":22,"currency":"USD"},"discount_uid":"membership-discount","uid":"nUXvdsIItfKko0dbYtY58C"},{"applied_money":{"amount":224,"currency":"USD"},"discount_uid":"labor-day-sale","uid":"qSdkOOOernlVQqsJ94SPjB"},{"applied_money":{"amount":100,"currency":"USD"},"discount_uid":"one-dollar-off","uid":"y7bVl4njrWAnfDwmz19izB"}],"applied_taxes":[{"applied_money":{"amount":374,"currency":"USD"},"tax_uid":"state-sales-tax","uid":"v1dAgrfUVUPTnVTf9sRPz"}],"base_price_money":{"amount":2200,"currency":"USD"},"catalog_object_id":"BEMYCSMIJL46OCDV4KYIKXIB","gross_sales_money":{"amount":4500,"currency":"USD"},"modifiers":[{"base_price_money":{"amount":50,"currency":"USD"},"catalog_object_id":"CHQX7Y4KY6N5KINJKZCFURPZ","name":"Well","total_price_money":{"amount":100,"currency":"USD"},"uid":"Lo3qMMckDluu9Qsb58d4CC"}],"name":"New York Steak","quantity":"2","total_discount_money":{"amount":346,"currency":"USD"},"total_money":{"amount":4528,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":374,"currency":"USD"},"uid":"v8ZuEXpOJpb0bazLuvrLDB","variation_name":"Larger","variation_total_price_money":{"amount":4400,"currency":"USD"}}],"location_id":"057P5VYJ4A5X1","net_amounts":{"discount_money":{"amount":433,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":510,"currency":"USD"},"tip_money":{"amount":0,"currency":"USD"},"total_money":{"amount":6176,"currency":"USD"}},"reference_id":"my-order-001","source":{"name":"My App"},"state":"OPEN","taxes":[{"applied_money":{"amount":510,"currency":"USD"},"name":"State Sales Tax","percentage":"9","scope":"ORDER","type":"ADDITIVE","uid":"state-sales-tax"}],"total_discount_money":{"amount":433,"currency":"USD"},"total_money":{"amount":6176,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":510,"currency":"USD"},"total_tip_money":{"amount":0,"currency":"USD"},"updated_at":"2020-01-17T20:47:53.293Z","version":1}}"##
            ),
            "CreateOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreatePaymentLinkResponse.self,
                ##"{"payment_link":{"created_at":"2022-04-25T23:58:01Z","id":"PKVT6XGJZXYUP3NZ","long_url":"https://checkout.square.site/EXAMPLE","order_id":"o4b7saqp4HzhNttf5AJxC0Srjd4F","url":"https://square.link/u/EXAMPLE","version":1},"related_resources":{"orders":[{"created_at":"2022-03-03T00:53:15.829Z","fulfillments":[{"state":"PROPOSED","type":"DIGITAL","uid":"bBpNrxjdQxGQP16sTmdzi"}],"id":"o4b7saqp4HzhNttf5AJxC0Srjd4F","line_items":[{"base_price_money":{"amount":12500,"currency":"USD"},"gross_sales_money":{"amount":12500,"currency":"USD"},"item_type":"ITEM","name":"Auto Detailing","quantity":"1","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":12500,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"8YX13D1U3jO7czP8JVrAR","variation_total_price_money":{"amount":12500,"currency":"USD"}}],"location_id":"{LOCATION_ID}","net_amounts":{"discount_money":{"amount":0,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":0,"currency":"USD"},"tip_money":{"amount":0,"currency":"USD"},"total_money":{"amount":12500,"currency":"USD"}},"source":{"name":"Test Online Checkout Application"},"state":"DRAFT","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":12500,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"total_tip_money":{"amount":0,"currency":"USD"},"updated_at":"2022-03-03T00:53:15.829Z","version":1}]}}"##
            ),
            "CreatePaymentLinkResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreatePaymentResponse.self,
                ##"{"payment":{"amount_money":{"amount":1000,"currency":"USD"},"app_fee_money":{"amount":10,"currency":"USD"},"application_details":{"application_id":"sq0ids-TcgftTEtKxJTRF1lCFJ9TA","square_product":"ECOMMERCE_API"},"approved_money":{"amount":1000,"currency":"USD"},"card_details":{"auth_result_code":"vNEn2f","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":11,"exp_year":2022,"fingerprint":"sq-1-Hxim77tbdcbGejOejnoAklBVJed2YFLTmirfl8Q5XZzObTc8qY_U8RkwzoNL8dCEcQ","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2021-10-13T21:14:29.732Z","captured_at":"2021-10-13T21:14:30.504Z"},"cvv_status":"CVV_ACCEPTED","entry_method":"ON_FILE","statement_description":"SQ *EXAMPLE TEST GOSQ.C","status":"CAPTURED"},"created_at":"2021-10-13T21:14:29.577Z","customer_id":"W92WH6P11H4Z77CTET0RNTGFW8","delay_action":"CANCEL","delay_duration":"PT168H","delayed_until":"2021-10-20T21:14:29.577Z","id":"R2B3Z8WMVt3EAmzYWLZvz7Y69EbZY","location_id":"L88917AVBK2S5","note":"Brief Description","order_id":"pRsjRTgFWATl7so6DxdKBJa7ssbZY","receipt_number":"R2B3","receipt_url":"https://squareup.com/receipt/preview/EXAMPLE_RECEIPT_ID","reference_id":"123456","risk_evaluation":{"created_at":"2021-10-13T21:14:30.423Z","risk_level":"NORMAL"},"source_type":"CARD","status":"COMPLETED","total_money":{"amount":1000,"currency":"USD"},"updated_at":"2021-10-13T21:14:30.504Z","version_token":"TPtNEOBOa6Qq6E3C3IjckSVOM6b3hMbfhjvTxHBQUsB6o"}}"##
            ),
            "CreatePaymentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateScheduledShiftResponse.self,
                ##"{"scheduled_shift":{"created_at":"2019-02-25T03:11:00-05:00","draft_shift_details":{"end_at":"2019-01-25T13:11:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Dont forget to prep the vegetables","start_at":"2019-01-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"id":"K0YH4CV5462JB","updated_at":"2019-02-25T03:11:00-05:00","version":1}}"##
            ),
            "CreateScheduledShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateShiftResponse.self,
                ##"{"shift":{"breaks":[{"break_type_id":"REGS1EQR1TPZ5","end_at":"2019-01-25T06:16:00-05:00","expected_duration":"PT5M","id":"X7GAQYVVRRG6P","is_paid":true,"name":"Tea Break","start_at":"2019-01-25T06:11:00-05:00"}],"created_at":"2019-02-28T00:39:02Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"employee_id":"ormj0jJJZ5OZIzxrZYJI","end_at":"2019-01-25T13:11:00-05:00","id":"K0YH4CV5462JB","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-25T03:11:00-05:00","status":"CLOSED","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York","updated_at":"2019-02-28T00:39:02Z","version":1,"wage":{"hourly_rate":{"amount":1100,"currency":"USD"},"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","tip_eligible":true,"title":"Barista"}}}"##
            ),
            "CreateShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateSubscriptionResponse.self,
                ##"{"subscription":{"card_id":"ccof:qy5x8hHGYsgLrp4Q4GB","created_at":"2023-06-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"56214fb2-cc85-47a1-93bc-44f3766bb56f","location_id":"S8GWD5R9QB376","phases":[{"order_template_id":"U2NaowWxzXwpsZU697x7ZHOAnCNZY","ordinal":0,"plan_phase_uid":"X2Q2AONPB3RB64Y27S25QCZP","uid":"873451e0-745b-4e87-ab0b-c574933fe616"}],"plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","source":{"name":"My Application"},"start_date":"2023-06-20","status":"ACTIVE","timezone":"America/Los_Angeles","version":1}}"##
            ),
            "CreateSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTeamMemberRequest.self,
                ##"{"idempotency_key":"idempotency-key-0","team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["YSGH2WBKG94QZ","GA2Y9HSJ8KRYT"]},"email_address":"joe_doe@gmail.com","family_name":"Doe","given_name":"Joe","phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE","wage_setting":{"is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"job_id":"FjS8x95cqHiMenw4f1NAUH4P","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":2000,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","pay_type":"HOURLY"}]}}}"##
            ),
            "CreateTeamMemberRequest"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTeamMemberResponse.self,
                ##"{"team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["GA2Y9HSJ8KRYT","YSGH2WBKG94QZ"]},"created_at":"2021-06-11T22:55:45Z","email_address":"joe_doe@example.com","family_name":"Doe","given_name":"Joe","id":"1yJlHapkseYnNPETIU1B","is_owner":false,"phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE","updated_at":"2021-06-11T22:55:45Z","wage_setting":{"created_at":"2021-06-11T22:55:45Z","is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"hourly_rate":{"amount":1443,"currency":"USD"},"job_id":"FjS8x95cqHiMenw4f1NAUH4P","job_title":"Manager","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":2000,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"1yJlHapkseYnNPETIU1B","updated_at":"2021-06-11T22:55:45Z","version":1}}}"##
            ),
            "CreateTeamMemberResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTerminalActionResponse.self,
                ##"{"action":{"app_id":"APP_ID","created_at":"2021-07-28T23:22:07.476Z","deadline_duration":"PT5M","device_id":"DEVICE_ID","id":"termapia:jveJIAkkAjILHkdCE","location_id":"LOCATION_ID","save_card_options":{"customer_id":"CUSTOMER_ID","reference_id":"user-id-1"},"status":"PENDING","type":"SAVE_CARD","updated_at":"2021-07-28T23:22:07.476Z"}}"##
            ),
            "CreateTerminalActionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTerminalCheckoutResponse.self,
                ##"{"checkout":{"amount_money":{"amount":2610,"currency":"USD"},"app_id":"APP_ID","created_at":"2020-04-06T16:39:32.545Z","deadline_duration":"PT5M","device_options":{"device_id":"dbb5d83a-7838-11ea-bc55-0242ac130003","skip_receipt_screen":false,"tip_settings":{"allow_tipping":false}},"id":"08YceKh7B3ZqO","location_id":"LOCATION_ID","note":"A brief note","payment_type":"CARD_PRESENT","reference_id":"id11572","status":"PENDING","updated_at":"2020-04-06T16:39:32.545Z"}}"##
            ),
            "CreateTerminalCheckoutResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTerminalRefundResponse.self,
                ##"{"refund":{"amount_money":{"amount":111,"currency":"CAD"},"app_id":"sandbox-sq0idb-c2OuYt13YaCAeJq_2cd8OQ","card":{"bin":"411111","card_brand":"INTERAC","card_type":"CREDIT","exp_month":1,"exp_year":2022,"fingerprint":"sq-1-B1fP9MNNmZgVVaPKRND6oDKYbz25S2cTvg9Mzwg3RMTK1zT1PiGRT-AE3nTA8vSmmw","last_4":"1111"},"created_at":"2020-09-29T15:21:46.771Z","deadline_duration":"PT5M","device_id":"f72dfb8e-4d65-4e56-aade-ec3fb8d33291","id":"009DP5HD-5O5OvgkcNUhl7JBuINflcjKqUzXZY","location_id":"76C9W6K8CNNQ5","order_id":"kcuKDKreRaI4gF4TjmEgZjHk8Z7YY","payment_id":"5O5OvgkcNUhl7JBuINflcjKqUzXZY","reason":"Returning items","status":"PENDING","updated_at":"2020-09-29T15:21:46.771Z"}}"##
            ),
            "CreateTerminalRefundResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTimecardResponse.self,
                ##"{"timecard":{"breaks":[{"break_type_id":"REGS1EQR1TPZ5","end_at":"2019-01-25T06:16:00-05:00","expected_duration":"PT5M","id":"X7GAQYVVRRG6P","is_paid":true,"name":"Tea Break","start_at":"2019-01-25T06:11:00-05:00"}],"created_at":"2019-02-28T00:39:02Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"end_at":"2019-01-25T13:11:00-05:00","id":"K0YH4CV5462JB","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-25T03:11:00-05:00","status":"CLOSED","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York","updated_at":"2019-02-28T00:39:02Z","version":1,"wage":{"hourly_rate":{"amount":1100,"currency":"USD"},"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","tip_eligible":true,"title":"Barista"}}}"##
            ),
            "CreateTimecardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateTransferOrderResponse.self,
                ##"{"transfer_order":{"created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-09T05:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"5","quantity_pending":"5","quantity_received":"0","uid":"1"},{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_002","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"3","quantity_pending":"3","quantity_received":"0","uid":"2"}],"notes":"Example transfer order for inventory redistribution between locations","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"DRAFT","tracking_number":"TRACK123456789","updated_at":"2025-01-15T10:30:00Z","version":1753109537351}}"##
            ),
            "CreateTransferOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateVendorResponse.self,
                ##"{"vendor":{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Joe's Fresh Seafood","note":"a vendor","status":"ACTIVE","updated_at":"2022-03-16T10:21:54.859Z","version":1}}"##
            ),
            "CreateVendorResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.CreateWebhookSubscriptionResponse.self,
                ##"{"subscription":{"api_version":"2021-12-15","created_at":"2022-01-10 23:29:48 +0000 UTC","enabled":true,"event_types":["payment.created","payment.updated"],"id":"wbhk_b35f6b3145074cf9ad513610786c19d5","name":"Example Webhook Subscription","notification_url":"https://example-webhook-url.com","signature_key":"1k9bIJKCeTmSQwyagtNRLg","updated_at":"2022-01-10 23:29:48 +0000 UTC"}}"##
            ),
            "CreateWebhookSubscriptionResponse"
        )
        #expect(try Self.roundTrips(Square.DeleteBookingCustomAttributeDefinitionResponse.self, ##"{"errors":[]}"##), "DeleteBookingCustomAttributeDefinitionResponse")
        #expect(try Self.roundTrips(Square.DeleteBookingCustomAttributeResponse.self, ##"{"errors":[]}"##), "DeleteBookingCustomAttributeResponse")
        #expect(try Self.roundTrips(Square.DeleteBreakTypeResponse.self, ##"{}"##), "DeleteBreakTypeResponse")
        #expect(
            try Self.roundTrips(Square.DeleteCatalogObjectResponse.self, ##"{"deleted_at":"2016-11-16T22:25:24.878Z","deleted_object_ids":["7SB3ZQYJ5GDMVFL7JK46JCHT","KQLFFHA6K6J3YQAQAWDQAL57"]}"##),
            "DeleteCatalogObjectResponse"
        )
        #expect(try Self.roundTrips(Square.DeleteCustomerCardResponse.self, ##"{}"##), "DeleteCustomerCardResponse")
        #expect(try Self.roundTrips(Square.DeleteCustomerCustomAttributeDefinitionResponse.self, ##"{}"##), "DeleteCustomerCustomAttributeDefinitionResponse")
        #expect(try Self.roundTrips(Square.DeleteCustomerCustomAttributeResponse.self, ##"{}"##), "DeleteCustomerCustomAttributeResponse")
        #expect(try Self.roundTrips(Square.DeleteCustomerGroupResponse.self, ##"{}"##), "DeleteCustomerGroupResponse")
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 101 to 125 are read and written`() throws {
        #expect(try Self.roundTrips(Square.DeleteCustomerResponse.self, ##"{}"##), "DeleteCustomerResponse")
        #expect(try Self.roundTrips(Square.DeleteDisputeEvidenceResponse.self, ##"{}"##), "DeleteDisputeEvidenceResponse")
        #expect(
            try Self.roundTrips(
                Square.DeleteInventoryAdjustmentReasonResponse.self,
                ##"{"adjustment_reason":{"created_at":"2026-07-15T18:24:31.000Z","direction":"DECREASE","id":{"custom_reason_id":"R5BX3PDCZ6EXAMPLE","type":"CUSTOM"},"is_deleted":true,"name":"Charitable donation","updated_at":"2026-07-15T19:05:44.000Z"},"errors":[]}"##
            ),
            "DeleteInventoryAdjustmentReasonResponse"
        )
        #expect(try Self.roundTrips(Square.DeleteInvoiceAttachmentResponse.self, ##"{}"##), "DeleteInvoiceAttachmentResponse")
        #expect(try Self.roundTrips(Square.DeleteInvoiceResponse.self, ##"{}"##), "DeleteInvoiceResponse")
        #expect(try Self.roundTrips(Square.DeleteLocationCustomAttributeDefinitionResponse.self, ##"{}"##), "DeleteLocationCustomAttributeDefinitionResponse")
        #expect(try Self.roundTrips(Square.DeleteLocationCustomAttributeResponse.self, ##"{}"##), "DeleteLocationCustomAttributeResponse")
        #expect(try Self.roundTrips(Square.DeleteLoyaltyRewardResponse.self, ##"{}"##), "DeleteLoyaltyRewardResponse")
        #expect(try Self.roundTrips(Square.DeleteMerchantCustomAttributeDefinitionResponse.self, ##"{}"##), "DeleteMerchantCustomAttributeDefinitionResponse")
        #expect(try Self.roundTrips(Square.DeleteMerchantCustomAttributeResponse.self, ##"{}"##), "DeleteMerchantCustomAttributeResponse")
        #expect(try Self.roundTrips(Square.DeleteOrderCustomAttributeDefinitionResponse.self, ##"{}"##), "DeleteOrderCustomAttributeDefinitionResponse")
        #expect(try Self.roundTrips(Square.DeleteOrderCustomAttributeResponse.self, ##"{}"##), "DeleteOrderCustomAttributeResponse")
        #expect(try Self.roundTrips(Square.DeletePaymentLinkResponse.self, ##"{"cancelled_order_id":"asx8LgZ6MRzD0fObfkJ6obBmSh4F","id":"MQASNYL6QB6DFCJ3"}"##), "DeletePaymentLinkResponse")
        #expect(try Self.roundTrips(Square.DeleteShiftResponse.self, ##"{}"##), "DeleteShiftResponse")
        #expect(try Self.roundTrips(Square.DeleteSnippetResponse.self, ##"{}"##), "DeleteSnippetResponse")
        #expect(
            try Self.roundTrips(
                Square.DeleteSubscriptionActionResponse.self,
                ##"{"subscription":{"card_id":"ccof:IkWfpLj4tNHMyFii3GB","charged_through_date":"2023-11-20","created_at":"2022-07-27T21:53:10Z","customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","id":"8151fc89-da15-4eb9-a685-1a70883cebfc","invoice_ids":["inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","inv:0-ChrcX_i3sNmfsHTGKhI4Wg2mceA"],"location_id":"S8GWD5R9QB376","paid_until_date":"2024-08-01","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","price_override_money":{"amount":25000,"currency":"USD"},"source":{"name":"My Application"},"start_date":"2022-07-27","status":"ACTIVE","timezone":"America/Los_Angeles"}}"##
            ),
            "DeleteSubscriptionActionResponse"
        )
        #expect(try Self.roundTrips(Square.DeleteTimecardResponse.self, ##"{}"##), "DeleteTimecardResponse")
        #expect(try Self.roundTrips(Square.DeleteTransferOrderResponse.self, ##"{}"##), "DeleteTransferOrderResponse")
        #expect(try Self.roundTrips(Square.DeleteWebhookSubscriptionResponse.self, ##"{}"##), "DeleteWebhookSubscriptionResponse")
        #expect(
            try Self.roundTrips(
                Square.DisableBankAccountResponse.self,
                ##"{"bank_account":{"account_number_suffix":"000","account_type":"CHECKING","bank_name":"Citizens Bank","country":"US","creditable":true,"currency":"USD","customer_id":"HM3B2D5JKGZ69359BTEHXM2V8M","debitable":true,"fingerprint":"sq-1-mO3XNctJpTLL8uYowOWpioS8nQyTc838gcBo90254XonoEJ_c7Uw6yqL6qihFNY8fA","holder_name":"Nicola Snow","id":"bact:OxfBTiXgByaXds1K4GB","primary_bank_identification_number":"011401533","status":"DISABLED","version":3}}"##
            ),
            "DisableBankAccountResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.DisableCardResponse.self,
                ##"{"card":{"billing_address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"bin":"411111","card_brand":"VISA","card_type":"CREDIT","cardholder_name":"Amelia Earhart","customer_id":"VDKXEEKPJN48QDG3BGGFAK05P8","enabled":false,"exp_month":11,"exp_year":2022,"fingerprint":"ex-p-cs80EK9Flz7LsCMv-szbptQ_ssAGrhemzSTsPFgt9nzyE6t7okiLIQc-qw_quqKX4Q","hsa_fsa":false,"id":"ccof:uIbfJXhXETSP197M3GB","last_4":"1111","merchant_id":"6SSW7HV8K2ST5","prepaid_type":"NOT_PREPAID","reference_id":"user-id-1","version":2}}"##
            ),
            "DisableCardResponse"
        )
        #expect(try Self.roundTrips(Square.DisableEventsResponse.self, ##"{}"##), "DisableEventsResponse")
        #expect(
            try Self.roundTrips(
                Square.DismissTerminalActionResponse.self,
                ##"{"action":{"app_id":"APP_ID","await_next_action":true,"await_next_action_duration":"PT5M","confirmation_options":{"agree_button_text":"Agree","body":"I agree to receive promotional emails about future events and activities.","decision":{"has_agreed":true},"disagree_button_text":"Decline","title":"Marketing communications"},"created_at":"2021-07-28T23:22:07.476Z","deadline_duration":"PT5M","device_id":"DEVICE_ID","id":"termapia:abcdefg1234567","status":"COMPLETED","type":"CONFIRMATION","updated_at":"2021-07-28T23:22:29.511Z"}}"##
            ),
            "DismissTerminalActionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.DismissTerminalCheckoutResponse.self,
                ##"{"checkout":{"amount_money":{"amount":2610,"currency":"USD"},"app_id":"APP_ID","created_at":"2023-11-29T14:59:50.682Z","deadline_duration":"PT5M","device_options":{"collect_signature":true,"device_id":"dbb5d83a-7838-11ea-bc55-0242ac130003","loyalty_settings":{"loyalty_screen_max_display_duration":"PT60S","show_card_linked_reward_redemption_screen":false,"show_loyalty_screen":false,"show_non_qualifying_loyalty_screen":false},"skip_receipt_screen":false,"tip_settings":{"allow_tipping":true,"custom_tip_field":false,"separate_tip_screen":true}},"id":"LmZEKbo3SBfqO","location_id":"LOCATION_ID","payment_ids":["D7vLJqMkvSoAlX4yyFzUitOy4EPZY"],"payment_options":{"autocomplete":true},"payment_type":"CARD_PRESENT","status":"COMPLETED","updated_at":"2023-11-29T15:00:18.936Z"}}"##
            ),
            "DismissTerminalCheckoutResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.DismissTerminalRefundResponse.self,
                ##"{"refund":{"amount_money":{"amount":111,"currency":"CAD"},"app_id":"APP_ID","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":12,"exp_year":2024,"fingerprint":"sq-1-ElNeDpZZqUBNDI7yNghyKO-o0yLXASp4qQDGIPtxnFvTTWoqdfdP6TV8gLsSxoztXA","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_details":{"auth_result_code":"RNy6Lf","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":12,"exp_year":2024,"fingerprint":"sq-1-ElNeDpZZqUBNDI7yNghyKO-o0yLXASp3qQDGIPtxnFvTTWoqdfdP6TV9gLsSxoztXA","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2023-11-30T16:15:06.645Z","captured_at":"2023-11-30T16:15:13.272Z"},"cvv_status":"CVV_ACCEPTED","device_details":{"device_credential":{"name":"Terminal API Device created on Nov 2, 2023","token":"9BFDXEYKB7H8Y"},"device_id":"f72dfb8e-4d65-4e56-aade-ec3fb8d33291","device_installation_id":"0ef67d8e-61a3-4418-a0be-c143bfe6108d"},"entry_method":"SWIPED","statement_description":"SQ TREATS","status":"CAPTURED"},"created_at":"2023-11-30T16:16:39.299Z","deadline_duration":"PT5M","device_id":"47776348fd8b32b9","id":"vjkNb2HD-xq5kiWWiJ7RhwrQnkxIn2N0l1nPZY","order_id":"s8OMhQcpEp1b61YywlccSHWqUaQZY","payment_id":"xq5kiWWiJ7RhwrQnkxIn2N0l1nPZY","reason":"Returning item","status":"IN_PROGRESS","updated_at":"2023-11-30T16:16:57.863Z"}}"##
            ),
            "DismissTerminalRefundResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 126 to 150 are read and written`() throws {
        #expect(try Self.roundTrips(Square.EnableEventsResponse.self, ##"{}"##), "EnableEventsResponse")
        #expect(
            try Self.roundTrips(
                Square.GetBankAccountByV1IdResponse.self,
                ##"{"bank_account":{"account_number_suffix":"971","account_type":"CHECKING","bank_name":"Bank Name","country":"US","creditable":false,"currency":"USD","debitable":false,"holder_name":"Jane Doe","id":"w3yRgCGYQnwmdl0R3GB","location_id":"S8GWD5example","primary_bank_identification_number":"112200303","status":"VERIFICATION_IN_PROGRESS","version":5}}"##
            ),
            "GetBankAccountByV1IdResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetBankAccountResponse.self,
                ##"{"bank_account":{"account_number_suffix":"000","account_type":"CHECKING","bank_name":"Citizens Bank","country":"US","creditable":true,"currency":"USD","customer_id":"HM3B2D5JKGZ69359BTEHXM2V8M","debitable":true,"fingerprint":"sq-1-mO3XNctJpTLL8uYowOWpioS8nQyTc838gcBo90254XonoEJ_c7Uw6yqL6qihFNY8fA","holder_name":"Nicola Snow","id":"bact:OxfBTiXgByaXds1K4GB","primary_bank_identification_number":"011401533","status":"VERIFIED","version":2}}"##
            ),
            "GetBankAccountResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetBreakTypeResponse.self,
                ##"{"break_type":{"break_name":"Lunch Break","created_at":"2019-02-21T17:50:00Z","expected_duration":"PT30M","id":"lA0mj_RSOprNPwMUXdYp","is_paid":true,"location_id":"059SB0E0WCNWS","updated_at":"2019-02-21T17:50:00Z","version":1}}"##
            ),
            "GetBreakTypeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetDeviceCodeResponse.self,
                ##"{"device_code":{"code":"EBCARJ","created_at":"2020-02-06T18:44:33.000Z","device_id":"907CS13101300122","id":"B3Z6NAMYQSMTM","location_id":"B5E4484SHHNYH","name":"Counter 1","pair_by":"2020-02-06T18:49:33.000Z","product_type":"TERMINAL_API","status":"PAIRED","status_changed_at":"2020-02-06T18:47:28.000Z"}}"##
            ),
            "GetDeviceCodeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetDeviceResponse.self,
                ##"{"device":{"attributes":{"manufacturer":"Square","manufacturers_id":"995CS397A6475287","merchant_token":"MLCHXZCBWFGDW","model":"T2","name":"Square Terminal 995","type":"TERMINAL","updated_at":"2023-09-29T13:12:22.365049321Z","version":"5.41.0085"},"components":[{"application_details":{"application_type":"TERMINAL_API","session_location":"LMN2K7S3RTOU3","version":"6.25"},"type":"APPLICATION"},{"card_reader_details":{"version":"3.53.70"},"type":"CARD_READER"},{"battery_details":{"external_power":"AVAILABLE_CHARGING","visible_percent":5},"type":"BATTERY"},{"type":"WIFI","wifi_details":{"active":true,"ip_address_v4":"10.0.0.7","secure_connection":"WPA/WPA2 PSK","signal_strength":{"value":2},"ssid":"Staff Network"}},{"ethernet_details":{"active":false},"type":"ETHERNET"}],"id":"device:995CS397A6475287","status":{"category":"AVAILABLE"}}}"##
            ),
            "GetDeviceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetEmployeeWageResponse.self,
                ##"{"employee_wage":{"employee_id":"33fJchumvVdJwxV0H6L9","hourly_rate":{"amount":2000,"currency":"USD"},"id":"pXS3qCv7BERPnEGedM4S8mhm","title":"Manager"}}"##
            ),
            "GetEmployeeWageResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetInvoiceResponse.self,
                ##"{"invoice":{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"created_at":"2020-06-18T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","reminders":[{"message":"Your invoice is due tomorrow","relative_scheduled_days":-1,"status":"PENDING","uid":"beebd363-e47f-4075-8785-c235aaa7df11"}],"request_type":"BALANCE","tipping_enabled":true,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"DRAFT","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2020-06-18T17:45:13Z","version":0}}"##
            ),
            "GetInvoiceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetPaymentRefundResponse.self,
                ##"{"refund":{"amount_money":{"amount":555,"currency":"USD"},"created_at":"2021-10-13T19:59:05.073Z","id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY_69MmgHubkLqx9wGhnmenRUHOaKitE6llfZuxcWYjGxd","location_id":"L88917AVBK2S5","order_id":"9ltv0bx5PuvGXUYHYHxYSKEqC3IZY","payment_id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","processing_fee":[{"amount_money":{"amount":-34,"currency":"USD"},"effective_at":"2021-10-13T21:34:35.000Z","type":"INITIAL"}],"reason":"Example Refund","status":"COMPLETED","updated_at":"2021-10-13T20:00:02.442Z"}}"##
            ),
            "GetPaymentRefundResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetPaymentResponse.self,
                ##"{"payment":{"amount_money":{"amount":555,"currency":"USD"},"application_details":{"application_id":"sq0ids-Pw67AZAlLVB7hsRmwlJPuA","square_product":"VIRTUAL_TERMINAL"},"approved_money":{"amount":555,"currency":"USD"},"card_details":{"auth_result_code":"2Nkw7q","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":11,"exp_year":2022,"fingerprint":"sq-1-Hxim77tbdcbGejOejnoAklBVJed2YFLTmirfl8Q5XZzObTc8qY_U8RkwzoNL8dCEcQ","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2021-10-13T19:34:33.680Z","captured_at":"2021-10-13T19:34:34.340Z"},"cvv_status":"CVV_ACCEPTED","entry_method":"KEYED","statement_description":"SQ *EXAMPLE TEST GOSQ.C","status":"CAPTURED"},"created_at":"2021-10-13T19:34:33.524Z","delay_action":"CANCEL","delay_duration":"PT168H","delayed_until":"2021-10-20T19:34:33.524Z","employee_id":"TMoK_ogh6rH1o4dV","id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","location_id":"L88917AVBK2S5","note":"Test Note","order_id":"d7eKah653Z579f3gVtjlxpSlmUcZY","processing_fee":[{"amount_money":{"amount":34,"currency":"USD"},"effective_at":"2021-10-13T21:34:35.000Z","type":"INITIAL"}],"receipt_number":"bP9m","receipt_url":"https://squareup.com/receipt/preview/bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","source_type":"CARD","status":"COMPLETED","team_member_id":"TMoK_ogh6rH1o4dV","total_money":{"amount":555,"currency":"USD"},"updated_at":"2021-10-13T19:34:34.339Z","version_token":"56pRkL3slrzet2iQrTp9n0bdJVYTB9YEWdTNjQfZOPV6o"}}"##
            ),
            "GetPaymentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetPayoutResponse.self,
                ##"{"payout":{"amount_money":{"amount":-103,"currency_code":"USD"},"arrival_date":"2022-03-24","created_at":"2022-03-24T03:07:09Z","destination":{"id":"bact:ZPp3oedR3AeEUNd3z7","type":"BANK_ACCOUNT"},"id":"po_f3c0fb38-a5ce-427d-b858-52b925b72e45","location_id":"L88917AVBK2S5","status":"PAID","type":"BATCH","updated_at":"2022-03-24T03:07:09Z","version":1}}"##
            ),
            "GetPayoutResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetShiftResponse.self,
                ##"{"shift":{"breaks":[{"break_type_id":"92EPDRQKJ5088","end_at":"2019-02-23T20:00:00-05:00","expected_duration":"PT1H","id":"M9BBKEPQAQD2T","is_paid":true,"name":"Lunch Break","start_at":"2019-02-23T19:00:00-05:00"}],"created_at":"2019-02-27T00:12:12Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"employee_id":"D71KRMQof6cXGUW0aAv7","end_at":"2019-02-23T21:00:00-05:00","id":"T35HMQSN89SV4","location_id":"PAA1RJZZKXBFG","start_at":"2019-02-23T18:00:00-05:00","status":"CLOSED","team_member_id":"D71KRMQof6cXGUW0aAv7","timezone":"America/New_York","updated_at":"2019-02-27T00:12:12Z","version":1,"wage":{"hourly_rate":{"amount":1457,"currency":"USD"},"job_id":"N4YKVLzFj3oGtNocqoYHYpW3","tip_eligible":true,"title":"Cashier"}}}"##
            ),
            "GetShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetTeamMemberWageResponse.self,
                ##"{"team_member_wage":{"hourly_rate":{"amount":2000,"currency":"USD"},"id":"pXS3qCv7BERPnEGedM4S8mhm","job_id":"jxJNN6eCJsLrhg5UFJrDWDGE","team_member_id":"33fJchumvVdJwxV0H6L9","tip_eligible":false,"title":"Manager"}}"##
            ),
            "GetTeamMemberWageResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetTerminalActionResponse.self,
                ##"{"action":{"app_id":"APP_ID","created_at":"2021-07-28T23:22:07.476Z","deadline_duration":"PT5M","device_id":"DEVICE_ID","id":"termapia:jveJIAkkAjILHkdCE","location_id":"LOCATION_ID","save_card_options":{"customer_id":"CUSTOMER_ID","reference_id":"user-id-1"},"status":"IN_PROGRESS","type":"SAVE_CARD","updated_at":"2021-07-28T23:22:08.301Z"}}"##
            ),
            "GetTerminalActionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetTerminalCheckoutResponse.self,
                ##"{"checkout":{"amount_money":{"amount":2610,"currency":"USD"},"app_id":"APP_ID","created_at":"2020-04-06T16:39:32.545Z","deadline_duration":"PT5M","device_options":{"device_id":"dbb5d83a-7838-11ea-bc55-0242ac130003","skip_receipt_screen":false,"tip_settings":{"allow_tipping":false}},"id":"08YceKh7B3ZqO","location_id":"LOCATION_ID","note":"A brief note","reference_id":"id11572","status":"IN_PROGRESS","updated_at":"2020-04-06T16:39:323.001Z"}}"##
            ),
            "GetTerminalCheckoutResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.GetTerminalRefundResponse.self,
                ##"{"refund":{"amount_money":{"amount":111,"currency":"CAD"},"app_id":"sandbox-sq0idb-c2OuYt13YaCAeJq_2cd8OQ","card":{"bin":"411111","card_brand":"INTERAC","card_type":"CREDIT","exp_month":1,"exp_year":2022,"fingerprint":"sq-1-B1fP9MNNmZgVVaPKRND6oDKYbz25S2cTvg9Mzwg3RMTK1zT1PiGRT-AE3nTA8vSmmw","last_4":"1111"},"created_at":"2020-09-29T15:21:46.771Z","deadline_duration":"PT5M","device_id":"f72dfb8e-4d65-4e56-aade-ec3fb8d33291","id":"009DP5HD-5O5OvgkcNUhl7JBuINflcjKqUzXZY","location_id":"76C9W6K8CNNQ5","order_id":"kcuKDKreRaI4gF4TjmEgZjHk8Z7YY","payment_id":"5O5OvgkcNUhl7JBuINflcjKqUzXZY","reason":"Returning item","refund_id":"5O5OvgkcNUhl7JBuINflcjKqUzXZY_43Q4iGp7sNeATiWrUruA1EYeMRUXaddXXlDDJ1EQLvb","status":"COMPLETED","updated_at":"2020-09-29T15:21:48.675Z"}}"##
            ),
            "GetTerminalRefundResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.LinkCustomerToGiftCardResponse.self,
                ##"{"gift_card":{"balance_money":{"amount":2500,"currency":"USD"},"created_at":"2021-03-25T05:13:01Z","customer_ids":["GKY0FZ3V717AH8Q2D821PNT2ZW"],"gan":"7783320005440920","gan_source":"SQUARE","id":"gftc:71ea002277a34f8a945e284b04822edb","state":"ACTIVE","type":"DIGITAL"}}"##
            ),
            "LinkCustomerToGiftCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListBankAccountsResponse.self,
                ##"{"bank_accounts":[{"account_number_suffix":"000","account_type":"CHECKING","bank_name":"Citizens Bank","country":"US","creditable":true,"currency":"USD","customer_id":"HM3B2D5JKGZ69359BTEHXM2V8M","debitable":true,"fingerprint":"sq-1-mO3XNctJpTLL8uYowOWpioS8nQyTc838gcBo90254XonoEJ_c7Uw6yqL6qihFNY8fA","holder_name":"Nicola Snow","id":"bact:OxfBTiXgByaXds1K4GB","primary_bank_identification_number":"011401533","status":"VERIFIED","version":2},{"account_number_suffix":"118","account_type":"CHECKING","bank_name":"Bank of America","country":"US","creditable":true,"currency":"USD","customer_id":"HM3B2D5JKGZ69359BTEHXM2V8M","debitable":true,"fingerprint":"sq-1-Poacr0bohmds1N--OseZUsG5kPwfCGxqYKlb-Q1Rxwsk0lxd1JLs4yaPDuMqIae7Qg","holder_name":"Nicola Snow","id":"bact:Msdfa2kgUDR9lMgk4GB","primary_bank_identification_number":"100210004","status":"DISABLED","version":3}]}"##
            ),
            "ListBankAccountsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListBookingCustomAttributeDefinitionsResponse.self,
                ##"{"cursor":"YEk4UPbUEsu8MUV0xouO5hCiFcD9T5ztB6UWEJq5vZnqBFmoBEi0j1j6HWYTFGMRre4p7T5wAQBj3Th1NX3XgBFcQVEVsIxUQ2NsbwjRitfoEZDml9uxxQXepowyRvCuSThHPbJSn7M7wInl3x8XypQF9ahVVQXegJ0CxEKc0SBH","custom_attribute_definitions":[{"created_at":"2022-11-16T15:27:30Z","description":"Update the description as desired.","key":"favoriteShampoo","name":"Favorite shampoo","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-11-16T15:39:38Z","version":3,"visibility":"VISIBILITY_READ_ONLY"},{"created_at":"2022-11-16T15:49:05Z","description":"Number of people in the party for dine-in","key":"partySize","name":"Party size","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-11-16T15:49:05Z","version":1,"visibility":"VISIBILITY_HIDDEN"}],"errors":[]}"##
            ),
            "ListBookingCustomAttributeDefinitionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListBookingCustomAttributesResponse.self,
                ##"{"custom_attributes":[{"created_at":"2022-11-16T15:50:27Z","key":"favoriteShampoo","updated_at":"2022-11-16T15:50:27Z","value":"Hydro-Cool","version":1,"visibility":"VISIBILITY_READ_ONLY"},{"created_at":"2022-11-16T15:51:53Z","key":"hasShoes","updated_at":"2022-11-16T15:51:53Z","value":false,"version":1,"visibility":"VISIBILITY_HIDDEN"}],"errors":[]}"##
            ),
            "ListBookingCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListBookingsResponse.self,
                ##"{"bookings":[{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"created_at":"2020-10-28T15:47:41Z","customer_id":"EX2QSVGTZN4K1E5QE1CBFNVQ8M","customer_note":"","id":"zkras0xv0xwswx","location_id":"LEQHH0YY8B42M","seller_note":"","start_at":"2020-11-26T13:00:00Z","status":"ACCEPTED","updated_at":"2020-10-28T15:49:25Z","version":1}],"cursor":null,"errors":[]}"##
            ),
            "ListBookingsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListBreakTypesResponse.self,
                ##"{"break_types":[{"break_name":"Coffee Break","created_at":"2019-01-22T20:47:37Z","expected_duration":"PT5M","id":"REGS1EQR1TPZ5","is_paid":false,"location_id":"PAA1RJZZKXBFG","updated_at":"2019-01-22T20:47:37Z","version":1},{"break_name":"Lunch Break","created_at":"2019-01-25T19:26:30Z","expected_duration":"PT1H","id":"92EPDRQKJ5088","is_paid":true,"location_id":"PAA1RJZZKXBFG","updated_at":"2019-01-25T19:26:30Z","version":3}],"cursor":"2fofTniCgT0yIPAq26kmk0YyFQJZfbWkh73OOnlTHmTAx13NgED"}"##
            ),
            "ListBreakTypesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCardsResponse.self,
                ##"{"cards":[{"billing_address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"bin":"411111","card_brand":"VISA","card_type":"CREDIT","cardholder_name":"Amelia Earhart","customer_id":"VDKXEEKPJN48QDG3BGGFAK05P8","enabled":true,"exp_month":11,"exp_year":2022,"fingerprint":"ex-p-cs80EK9Flz7LsCMv-szbptQ_ssAGrhemzSTsPFgt9nzyE6t7okiLIQc-qw_quqKX4Q","hsa_fsa":false,"id":"ccof:uIbfJXhXETSP197M3GB","last_4":"1111","merchant_id":"6SSW7HV8K2ST5","prepaid_type":"NOT_PREPAID","reference_id":"user-id-1","version":1}]}"##
            ),
            "ListCardsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCashDrawerShiftEventsResponse.self,
                ##"{"cash_drawer_shift_events":[{"created_at":"2019-11-22T00:43:02.000Z","description":"","event_money":{"amount":100,"currency":"USD"},"event_type":"CASH_TENDER_PAYMENT","id":"9F07DB01-D85A-4B77-88C3-D5C64CEB5155","team_member_id":""},{"created_at":"2019-11-22T00:43:12.000Z","description":"","event_money":{"amount":250,"currency":"USD"},"event_type":"CASH_TENDER_PAYMENT","id":"B2854CEA-A781-49B3-8F31-C64558231F48","team_member_id":""},{"created_at":"2019-11-22T00:43:23.000Z","description":"","event_money":{"amount":250,"currency":"USD"},"event_type":"CASH_TENDER_CANCELLED_PAYMENT","id":"B5FB7F72-95CD-44A3-974D-26C41064D042","team_member_id":""},{"created_at":"2019-11-22T00:43:46.000Z","description":"","event_money":{"amount":100,"currency":"USD"},"event_type":"CASH_TENDER_REFUND","id":"0B425480-8504-40B4-A867-37B23543931B","team_member_id":""},{"created_at":"2019-11-22T00:44:18.000Z","description":"Transfer from another drawer","event_money":{"amount":10000,"currency":"USD"},"event_type":"PAID_IN","id":"8C66E60E-FDCF-4EEF-A98D-3B14B7ED5CBE","team_member_id":""},{"created_at":"2019-11-22T00:44:29.000Z","description":"Transfer out to another drawer","event_money":{"amount":10000,"currency":"USD"},"event_type":"PAID_OUT","id":"D5ACA7FE-C64D-4ADA-8BC8-82118A2DAE4F","team_member_id":""}]}"##
            ),
            "ListCashDrawerShiftEventsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCashDrawerShiftsResponse.self,
                ##"{"cash_drawer_shifts":[{"closed_at":"2019-11-22T00:44:49.000Z","closed_cash_money":{"amount":9970,"currency":"USD"},"description":"Misplaced some change","ended_at":"2019-11-22T00:44:49.000Z","expected_cash_money":{"amount":10000,"currency":"USD"},"id":"DCC99978-09A6-4926-849F-300BE9C5793A","opened_at":"2019-11-22T00:42:54.000Z","opened_cash_money":{"amount":10000,"currency":"USD"},"state":"CLOSED"}]}"##
            ),
            "ListCashDrawerShiftsResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 151 to 175 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.ListCatalogResponse.self,
                ##"{"objects":[{"category_data":{"name":"Beverages"},"id":"5ZYQZZ2IECPVJ2IJ5KQPRDC3","is_deleted":false,"present_at_all_locations":true,"type":"CATEGORY","updated_at":"2017-02-21T14:50:26.495Z","version":1487688626495},{"id":"L5R47DGBZOOVKCAFIXC56AEN","is_deleted":false,"present_at_all_locations":true,"tax_data":{"calculation_phase":"TAX_SUBTOTAL_PHASE","enabled":true,"inclusion_type":"ADDITIVE","name":"Sales Tax","percentage":"5.0"},"type":"TAX","updated_at":"2017-02-21T14:50:26.495Z","version":1487688626495}]}"##
            ),
            "ListCatalogResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListChannelsResponse.self,
                ##"{"channels":[{"created_at":"2022-10-25T16:27:00Z","id":"CH_9C03D0B59","merchant_id":"ML64FACEA","name":"Contoso Fulfillment Application","reference":{"id":"OA_9C03D0444","type":"OAUTH_APPLICATION"},"status":"ACTIVE","updated_at":"2022-10-25T16:48:00Z","version":1}]}"##
            ),
            "ListChannelsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCustomerCustomAttributeDefinitionsResponse.self,
                ##"{"cursor":"YEk4UPbUEsu8MUV0xouO5hCiFcD9T5ztB6UWEJq5vZnqBFmoBEi0j1j6HWYTFGMRre4p7T5wAQBj3Th1NX3XgBFcQVEVsIxUQ2NsbwjRitfoEZDml9uxxQXepowyRvCuSThHPbJSn7M7wInl3x8XypQF9ahVVQXegJ0CxEKc0SBH","custom_attribute_definitions":[{"created_at":"2022-04-26T15:27:30Z","description":"Update the description as desired.","key":"favoritemovie","name":"Favorite Movie","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-04-26T15:39:38Z","version":3,"visibility":"VISIBILITY_READ_ONLY"},{"created_at":"2022-04-26T15:49:05Z","description":"Customer owns movie.","key":"ownsmovie","name":"Owns Movie","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Boolean"},"updated_at":"2022-04-26T15:49:05Z","version":1,"visibility":"VISIBILITY_HIDDEN"}]}"##
            ),
            "ListCustomerCustomAttributeDefinitionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCustomerCustomAttributesResponse.self,
                ##"{"custom_attributes":[{"created_at":"2022-04-26T15:50:27Z","key":"favoritemovie","updated_at":"2022-04-26T15:50:27Z","value":"Dune","version":1,"visibility":"VISIBILITY_READ_ONLY"},{"created_at":"2022-04-26T15:51:53Z","key":"ownsmovie","updated_at":"2022-04-26T15:51:53Z","value":false,"version":1,"visibility":"VISIBILITY_HIDDEN"}]}"##
            ),
            "ListCustomerCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCustomerGroupsResponse.self,
                ##"{"groups":[{"created_at":"2020-04-13T21:54:57.863Z","id":"2TAT3CMH4Q0A9M87XJZED0WMR3","name":"Loyal Customers","updated_at":"2020-04-13T21:54:58Z"},{"created_at":"2020-04-13T21:55:18.795Z","id":"4XMEHESXJBNE9S9JAKZD2FGB14","name":"Super Loyal Customers","updated_at":"2020-04-13T21:55:19Z"}]}"##
            ),
            "ListCustomerGroupsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCustomerSegmentsResponse.self,
                ##"{"segments":[{"created_at":"2020-01-09T19:33:24.469Z","id":"GMNXRZVEXNQDF.CHURN_RISK","name":"Lapsed","updated_at":"2020-04-13T21:47:04Z"},{"created_at":"2020-01-09T19:33:24.486Z","id":"GMNXRZVEXNQDF.LOYAL","name":"Regulars","updated_at":"2020-04-13T21:47:04Z"},{"created_at":"2020-01-09T19:33:21.813Z","id":"GMNXRZVEXNQDF.REACHABLE","name":"Reachable","updated_at":"2020-04-13T21:47:04Z"},{"created_at":"2020-01-09T19:33:25Z","id":"gv2:KF92J19VXN5FK30GX2E8HSGQ20","name":"Instant Profile","updated_at":"2020-04-13T23:01:03Z"}]}"##
            ),
            "ListCustomerSegmentsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListCustomersResponse.self,
                ##"{"customers":[{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2016-03-23T20:21:54.859Z","creation_source":"THIRD_PARTY","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","group_ids":["545AXB44B4XXWMVQ4W8SBT3HHF"],"id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","note":"a customer","phone_number":"+1-212-555-4240","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID","segment_ids":["1KB9JE5EGJXCW.REACHABLE"],"updated_at":"2016-03-23T20:21:55Z","version":1}]}"##
            ),
            "ListCustomersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListDeviceCodesResponse.self,
                ##"{"device_codes":[{"code":"EBCARJ","created_at":"2020-02-06T18:44:33.000Z","device_id":"907CS13101300122","id":"B3Z6NAMYQSMTM","location_id":"B5E4484SHHNYH","name":"Counter 1","pair_by":"2020-02-06T18:49:33.000Z","product_type":"TERMINAL_API","status":"PAIRED","status_changed_at":"2020-02-06T18:47:28.000Z"},{"code":"GVXNYN","created_at":"2020-02-07T19:55:04.000Z","id":"YKGMJMYK8H4PQ","location_id":"A6SYFRSV4WAFW","name":"Unused device code","pair_by":"2020-02-07T20:00:04.000Z","product_type":"TERMINAL_API","status":"UNPAIRED","status_changed_at":"2020-02-07T19:55:04.000Z"}]}"##
            ),
            "ListDeviceCodesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListDevicesResponse.self,
                ##"{"cursor":"GcXjlV2iaizH7R0fMT6wUDbw6l4otigjzx8XOOspUKHo9EPLRByM","devices":[{"attributes":{"manufacturer":"Square","manufacturers_id":"995CS397A6475287","merchant_token":"MLCHNZCBWFDZB","model":"Square Terminal (1st Gen, v2)","name":"Square Terminal 5287","type":"TERMINAL","updated_at":"2025-08-19T13:04:56.335762883Z","version":"5.57.0067"},"components":[{"application_details":{"application_type":"TERMINAL_API","session_location":"LMN2K7S3RTOU3","version":"6.77"},"type":"APPLICATION"},{"card_reader_details":{"version":"4.1.51"},"type":"CARD_READER"},{"battery_details":{"external_power":"AVAILABLE_CHARGING","visible_percent":77},"type":"BATTERY"},{"type":"WIFI","wifi_details":{"active":true,"ip_address_v4":"10.0.0.7","secure_connection":"WPA/WPA2 PSK","signal_strength":{"value":2},"ssid":"Staff Network"}},{"ethernet_details":{"active":false},"type":"ETHERNET"}],"id":"device:995CS397A6475287","status":{"category":"AVAILABLE"}},{"attributes":{"manufacturer":"Square","manufacturers_id":"998WS21803L03559","merchant_token":"MLCHXZCBWFGDW","model":"Square Handheld (1st Gen, v1)","name":"Square Terminal 3559","type":"HANDHELD","updated_at":"2025-08-19T12:39:56.335742073Z","version":"7.21.0017"},"components":[{"application_details":{"application_type":"TERMINAL_API","session_location":"LMN2K7S3RTOU3","version":"6.77"},"type":"APPLICATION"},{"card_reader_details":{"version":"4.5.58"},"type":"CARD_READER"},{"battery_details":{"external_power":"AVAILABLE_CHARGING","visible_percent":22},"type":"BATTERY"},{"type":"WIFI","wifi_details":{"active":true,"ip_address_v4":"10.0.0.7","secure_connection":"WPA/WPA2 PSK","signal_strength":{"value":2},"ssid":"Staff Network"}},{"ethernet_details":{"active":false},"type":"ETHERNET"}],"id":"device:998WS21803L03559","status":{"category":"NEEDS_ATTENTION"}}]}"##
            ),
            "ListDevicesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListDisputeEvidenceResponse.self,
                ##"{"evidence":[{"dispute_id":"bVTprrwk0gygTLZ96VX1oB","evidence_file":{"filename":"customer-interaction","filetype":"JPG"},"evidence_type":"CARDHOLDER_COMMUNICATION","id":"CpfnkwGselCwS8QFvxN6","uploaded_at":"2022-05-10T15:57:13.802Z"},{"dispute_id":"bVTprrwk0gygTLZ96VX1oB","evidence_file":{"filename":"","filetype":""},"evidence_type":"REBUTTAL_EXPLANATION","id":"TOomLInj6iWmP3N8qfCXrB","uploaded_at":"2022-05-18T16:01:10.000Z"}]}"##
            ),
            "ListDisputeEvidenceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListDisputesResponse.self,
                ##"{"cursor":"G1aSTRm48CLjJsg6Sg3hQN1b1OMaoVuG","disputes":[{"amount_money":{"amount":2500,"currency":"USD"},"brand_dispute_id":"100000809947","card_brand":"VISA","created_at":"2022-06-29T18:45:22.265Z","disputed_payment":{"payment_id":"zhyh1ch64kRBrrlfVhwjCEjZWzNZY"},"due_at":"2022-07-13T00:00:00.000Z","id":"XDgyFu7yo1E2S5lQGGpYn","location_id":"L1HN3ZMQK64X9","reason":"NO_KNOWLEDGE","reported_at":"2022-06-29T00:00:00.000Z","state":"ACCEPTED","updated_at":"2022-07-07T19:14:42.650Z","version":2},{"amount_money":{"amount":2209,"currency":"USD"},"brand_dispute_id":"r5Of6YaGT7AdeRaVoAGCJw","card_brand":"VISA","created_at":"2022-04-29T18:45:22.265Z","disputed_payment":{"payment_id":"zhyh1ch64kRBrrlfVhwjCEjZWzNZY"},"due_at":"2022-05-13T00:00:00.000Z","id":"jLGg7aXC7lvKPr9PISt0T","location_id":"18YC4JDH91E1H","reason":"NOT_AS_DESCRIBED","reported_at":"2022-04-29T00:00:00.000Z","state":"EVIDENCE_REQUIRED","updated_at":"2022-04-29T18:45:22.265Z","version":1}]}"##
            ),
            "ListDisputesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListEmployeeWagesResponse.self,
                ##"{"cursor":"2fofTniCgT0yIPAq26kmk0YyFQJZfbWkh73OOnlTHmTAx13NgED","employee_wages":[{"employee_id":"33fJchumvVdJwxV0H6L9","hourly_rate":{"amount":3250,"currency":"USD"},"id":"pXS3qCv7BERPnEGedM4S8mhm","title":"Manager"},{"employee_id":"33fJchumvVdJwxV0H6L9","hourly_rate":{"amount":2600,"currency":"USD"},"id":"rZduCkzYDUVL3ovh1sQgbue6","title":"Cook"},{"employee_id":"33fJchumvVdJwxV0H6L9","hourly_rate":{"amount":1600,"currency":"USD"},"id":"FxLbs5KpPUHa8wyt5ctjubDX","title":"Barista"},{"employee_id":"33fJchumvVdJwxV0H6L9","hourly_rate":{"amount":1700,"currency":"USD"},"id":"vD1wCgijMDR3cX5TPnu7VXto","title":"Cashier"}]}"##
            ),
            "ListEmployeeWagesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListEventTypesResponse.self,
                ##"{"event_types":["inventory.count.updated"],"metadata":[{"api_version_introduced":"2018-07-12","event_type":"inventory.count.updated","release_status":"PUBLIC"}]}"##
            ),
            "ListEventTypesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListGiftCardActivitiesResponse.self,
                ##"{"gift_card_activities":[{"created_at":"2021-06-02T22:26:38.000Z","gift_card_balance_money":{"amount":700,"currency":"USD"},"gift_card_gan":"7783320002929081","gift_card_id":"gftc:6d55a72470d940c6ba09c0ab8ad08d20","id":"gcact_897698f894b44b3db46c6147e26a0e19","location_id":"81FN9BNFZTKS4","payment_id":"dEv2eksNPy6GqdYiLe4ZBNk6HqXZY","redeem_activity_details":{"amount_money":{"amount":300,"currency":"USD"}},"status":"COMPLETED","type":"REDEEM"},{"activate_activity_details":{"amount_money":{"amount":1000,"currency":"USD"},"line_item_uid":"eIWl7X0nMuO9Ewbh0ChIx","order_id":"jJNGHm4gLI6XkFbwtiSLqK72KkAZY"},"created_at":"2021-05-20T22:26:54.000Z","gift_card_balance_money":{"amount":1000,"currency":"USD"},"gift_card_gan":"7783320002929081","gift_card_id":"gftc:6d55a72470d940c6ba09c0ab8ad08d20","id":"gcact_b968ebfc7d46437b945be7b9e09123b4","location_id":"81FN9BNFZTKS4","type":"ACTIVATE"}]}"##
            ),
            "ListGiftCardActivitiesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListGiftCardsResponse.self,
                ##"{"cursor":"JbFmyvUpaNKsfC1hoLSA4WlqkgkZXTWeKuStajR5BkP7OE0ETAbeWSi6U6u7sH","gift_cards":[{"balance_money":{"amount":3900,"currency":"USD"},"created_at":"2021-06-09T22:26:54.000Z","gan":"7783320008524605","gan_source":"SQUARE","id":"gftc:00113070ba5745f0b2377c1b9570cb03","state":"ACTIVE","type":"DIGITAL"},{"balance_money":{"amount":2000,"currency":"USD"},"created_at":"2021-05-20T22:26:54.000Z","gan":"7783320002692465","gan_source":"SQUARE","id":"gftc:00128a12725b41e58e0de1d20497a9dd","state":"ACTIVE","type":"DIGITAL"}]}"##
            ),
            "ListGiftCardsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListInventoryAdjustmentReasonsResponse.self,
                ##"{"adjustment_reasons":[{"direction":"INCREASE","id":{"type":"RECEIVED"}},{"direction":"DECREASE","id":{"type":"DAMAGED"}},{"created_at":"2026-07-15T18:24:31.000Z","direction":"DECREASE","id":{"custom_reason_id":"R5BX3PDCZ6EXAMPLE","type":"CUSTOM"},"is_deleted":false,"name":"Donated to charity","updated_at":"2026-07-15T18:24:31.000Z"}],"errors":[]}"##
            ),
            "ListInventoryAdjustmentReasonsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListInvoicesResponse.self,
                ##"{"cursor":"ChoIDhIWVm54ZVRhLXhySFBOejBBM2xJb2daUQoFCI4IGAE","invoices":[{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"attachments":[{"description":"Service contract","filename":"file.jpg","filesize":102705,"hash":"273ee02cb6f5f8a3a8ca23604930dd53","id":"inva:0-3bB9ZuDHiziThQhuC4fwWt","mime_type":"image/jpeg","uploaded_at":"2030-01-13T21:24:10Z"}],"created_at":"2030-01-13T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","reminders":[{"message":"Your invoice is due tomorrow","relative_scheduled_days":-1,"status":"PENDING","uid":"beebd363-e47f-4075-8785-c235aaa7df11"}],"request_type":"BALANCE","tipping_enabled":true,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"DRAFT","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2030-01-13T21:24:10Z","version":1},{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":true},"created_at":"2021-01-23T15:29:12Z","delivery_method":"EMAIL","id":"inv:0-ChC366qAfskpGrBI_1bozs9mEA3","invoice_number":"inv-455","location_id":"ES0RJRZYEC39A","next_payment_amount_money":{"amount":3000,"currency":"USD"},"order_id":"a65jnS8NXbfprvGJzY9F4fQTuaB","payment_requests":[{"automatic_payment_source":"CARD_ON_FILE","card_id":"ccof:IkWfpLj4tNHMyFii3GB","computed_amount_money":{"amount":1000,"currency":"USD"},"due_date":"2021-01-23","percentage_requested":"25","request_type":"DEPOSIT","tipping_enabled":false,"total_completed_amount_money":{"amount":1000,"currency":"USD"},"uid":"66c3bdfd-5090-4ff9-a8a0-c1e1a2ffa176"},{"automatic_payment_source":"CARD_ON_FILE","card_id":"ccof:IkWfpLj4tNHMyFii3GB","computed_amount_money":{"amount":3000,"currency":"USD"},"due_date":"2021-06-15","request_type":"BALANCE","tipping_enabled":false,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"120c5e18-4f80-4f6b-b159-774cb9bf8f99"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"public_url":"https://squareup.com/pay-invoice/invtmp:5e22a2c2-47c1-46d6-b061-808764dfe2b9","sale_or_service_date":"2030-01-24","status":"PARTIALLY_PAID","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","updated_at":"2021-01-23T15:29:56Z","version":3}]}"##
            ),
            "ListInvoicesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListJobsResponse.self,
                ##"{"jobs":[{"created_at":"2021-06-11T22:55:45Z","id":"VDNpRv8da51NU8qZFC5zDWpF","is_tip_eligible":true,"title":"Cashier","updated_at":"2021-06-11T22:55:45Z","version":2},{"created_at":"2021-06-11T22:55:45Z","id":"FjS8x95cqHiMenw4f1NAUH4P","is_tip_eligible":false,"title":"Chef","updated_at":"2021-06-11T22:55:45Z","version":1}]}"##
            ),
            "ListJobsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListLocationBookingProfilesResponse.self,
                ##"{"errors":[],"location_booking_profiles":[{"booking_site_url":"https://squareup.com/book/LY6WNBPVM6VGV/testbusiness","location_id":"LY6WNBPVM6VGV","online_booking_enabled":true},{"location_id":"PYTRNBPVMJUPV","online_booking_enabled":false}]}"##
            ),
            "ListLocationBookingProfilesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListLocationCustomAttributeDefinitionsResponse.self,
                ##"{"cursor":"ImfNzWVSiAYyiAR4gEcxDJ75KZAOSjX8H2BVHUTR0ofCtp4SdYvrUKbwYY2aCH2WqZ2FsfAuylEVUlTfaINg3ecIlFpP9Y5Ie66w9NSg9nqdI5fCJ6qdH2s0za5m2plFonsjIuFaoN89j78ROUwuSOzD6mFZPcJHhJ0CxEKc0SBH","custom_attribute_definitions":[{"created_at":"2022-12-02T19:50:21.832Z","description":"Location's phone number","key":"phone-number","name":"phone number","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.PhoneNumber"},"updated_at":"2022-12-02T19:50:21.832Z","version":1,"visibility":"VISIBILITY_READ_ONLY"},{"created_at":"2022-12-02T19:06:36.559Z","description":"Bestselling item at location","key":"bestseller","name":"Bestseller","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-12-03T10:17:52.341Z","version":4,"visibility":"VISIBILITY_READ_WRITE_VALUES"}]}"##
            ),
            "ListLocationCustomAttributeDefinitionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListLocationCustomAttributesResponse.self,
                ##"{"custom_attributes":[{"created_at":"2022-12-12T18:13:03.745Z","key":"phone-number","updated_at":"2022-12-12T18:13:03.745Z","value":"+12223334444","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},{"created_at":"2022-12-12T19:27:57.975Z","key":"bestseller","updated_at":"2022-12-12T19:27:57.975Z","value":"hot cocoa","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}]}"##
            ),
            "ListLocationCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListLocationsResponse.self,
                ##"{"locations":[{"address":{"address_line_1":"123 Main St","administrative_district_level_1":"CA","country":"US","locality":"San Francisco","postal_code":"94114"},"business_name":"Jet Fuel Coffee","capabilities":["CREDIT_CARD_PROCESSING"],"country":"US","created_at":"2016-09-19T17:33:12Z","currency":"USD","id":"18YC4JDH91E1H","language_code":"en-US","merchant_id":"3MYCJG5GVYQ8Q","name":"Grant Park","phone_number":"+1 650-354-7217","status":"ACTIVE","timezone":"America/Los_Angeles"},{"address":{"address_line_1":"1234 Peachtree St. NE","administrative_district_level_1":"GA","locality":"Atlanta","postal_code":"30309"},"business_name":"Jet Fuel Coffee","capabilities":["CREDIT_CARD_PROCESSING"],"coordinates":{"latitude":33.7889,"longitude":-84.3841},"country":"US","created_at":"2022-02-19T17:58:25Z","currency":"USD","description":"Midtown Atlanta store","id":"3Z4V4WHQK64X9","language_code":"en-US","mcc":"7299","merchant_id":"3MYCJG5GVYQ8Q","name":"Midtown","status":"ACTIVE","timezone":"America/New_York","type":"PHYSICAL"}]}"##
            ),
            "ListLocationsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListLoyaltyPromotionsResponse.self,
                ##"{"loyalty_promotions":[{"available_time":{"start_date":"2022-08-16","time_periods":["BEGIN:VEVENT\nDTSTART:20220816T160000\nDURATION:PT2H\nRRULE:FREQ=WEEKLY;BYDAY=TU\nEND:VEVENT"]},"created_at":"2022-08-16T08:38:54Z","id":"loypromo_f0f9b849-725e-378d-b810-511237e07b67","incentive":{"points_multiplier_data":{"multiplier":"3.000","points_multiplier":3},"type":"POINTS_MULTIPLIER"},"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","name":"Tuesday Happy Hour Promo","qualifying_item_variation_ids":["CJ3RYL56ITAKMD4VRCM7XERS","AT3RYLR3TUA9C34VRCB7X5RR"],"status":"ACTIVE","trigger_limit":{"interval":"DAY","times":1},"updated_at":"2022-08-16T08:38:54Z"},{"available_time":{"end_date":"2022-08-01","start_date":"2022-07-01","time_periods":["BEGIN:VEVENT\nDTSTART:20220704T090000\nDURATION:PT8H\nRRULE:FREQ=WEEKLY;UNTIL=20220801T000000;BYDAY=MO\nEND:VEVENT","BEGIN:VEVENT\nDTSTART:20220705T090000\nDURATION:PT8H\nRRULE:FREQ=WEEKLY;UNTIL=20220801T000000;BYDAY=TU\nEND:VEVENT","BEGIN:VEVENT\nDTSTART:20220706T090000\nDURATION:PT8H\nRRULE:FREQ=WEEKLY;UNTIL=20220801T000000;BYDAY=WE\nEND:VEVENT","BEGIN:VEVENT\nDTSTART:20220707T090000\nDURATION:PT8H\nRRULE:FREQ=WEEKLY;UNTIL=20220801T000000;BYDAY=TH\nEND:VEVENT","BEGIN:VEVENT\nDTSTART:20220701T090000\nDURATION:PT8H\nRRULE:FREQ=WEEKLY;UNTIL=20220801T000000;BYDAY=FR\nEND:VEVENT"]},"created_at":"2022-06-27T15:37:38Z","id":"loypromo_e696f057-2286-35ff-8108-132241328106","incentive":{"points_multiplier_data":{"multiplier":"2.000","points_multiplier":2},"type":"POINTS_MULTIPLIER"},"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","minimum_spend_amount_money":{"amount":2000,"currency":"USD"},"name":"July Special","qualifying_category_ids":["XTQPYLR3IIU9C44VRCB3XD12"],"status":"ENDED","trigger_limit":{"interval":"ALL_TIME","times":5},"updated_at":"2022-06-27T15:37:38Z"}]}"##
            ),
            "ListLoyaltyPromotionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListMerchantCustomAttributeDefinitionsResponse.self,
                ##"{"cursor":"ImfNzWVSiAYyiAR4gEcxDJ75KZAOSjX8H2BVHUTR0ofCtp4SdYvrUKbwYY2aCH2WqZ2FsfAuylEVUlTfaINg3ecIlFpP9Y5Ie66w9NSg9nqdI5fCJ6qdH2s0za5m2plFonsjIuFaoN89j78ROUwuSOzD6mFZPcJHhJ0CxEKc0SBH","custom_attribute_definitions":[{"created_at":"2023-05-05T16:50:21.832Z","description":"Whether the merchant has seen the tutorial screen for using the app.","key":"has_seen_tutorial","name":"NAME","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Boolean"},"updated_at":"2023-05-05T16:50:21.832Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},{"created_at":"2023-05-05T19:06:36.559Z","description":"This is the other name this merchant goes by.","key":"alternative_seller_name","name":"Alternative Merchant Name","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2023-05-05T10:17:52.341Z","version":4,"visibility":"VISIBILITY_READ_ONLY"}]}"##
            ),
            "ListMerchantCustomAttributeDefinitionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListMerchantCustomAttributesResponse.self,
                ##"{"custom_attributes":[{"created_at":"2023-05-05T18:13:03.745Z","key":"has_seen_tutorial","updated_at":"2023-05-05T18:13:03.745Z","value":true,"version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},{"created_at":"2023-05-05T19:27:57.975Z","key":"alternative_seller_name","updated_at":"2023-05-05T19:27:57.975Z","value":"Ultimate Sneaker Store","version":1,"visibility":"VISIBILITY_READ_ONLY"}]}"##
            ),
            "ListMerchantCustomAttributesResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 176 to 200 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.ListMerchantsResponse.self,
                ##"{"merchant":[{"business_name":"Apple A Day","country":"US","created_at":"2021-12-10T19:25:52.484Z","currency":"USD","id":"DM7VKY8Q63GNP","language_code":"en-US","main_location_id":"9A65CGC72ZQG1","status":"ACTIVE"}]}"##
            ),
            "ListMerchantsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListOrderCustomAttributeDefinitionsResponse.self,
                ##"{"custom_attribute_definitions":[{"created_at":"2022-11-16T18:03:44.051Z","description":"The number of people seated at a table","key":"cover-count","name":"Cover count","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-11-16T18:03:44.051Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},{"created_at":"2022-11-16T18:04:32.059Z","description":"The identifier for a particular seat","key":"seat-number","name":"Seat number","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-11-16T18:04:32.059Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},{"created_at":"2022-11-16T18:04:21.912Z","description":"The identifier for a particular table","key":"table-number","name":"Table number","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-11-16T18:04:21.912Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}]}"##
            ),
            "ListOrderCustomAttributeDefinitionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListOrderCustomAttributesResponse.self,
                ##"{"custom_attributes":[{"created_at":"2022-11-10T17:31:36.111Z","key":"wayne-test-15","updated_at":"2022-11-10T17:31:36.111Z","value":"TEST","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}]}"##
            ),
            "ListOrderCustomAttributesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListPaymentLinksResponse.self,
                ##"{"cursor":"MTY1NQ==","payment_links":[{"checkout_options":{"ask_for_shipping_address":true},"created_at":"2022-04-26T00:15:15Z","id":"TN4BWEDJ9AI5MBIV","order_id":"Qqc6yppGvxVwc46Cch4zHTaJqc4F","payment_note":"test","updated_at":"2022-04-26T00:18:24Z","url":"https://square.link/u/EXAMPLE","version":2},{"created_at":"2022-04-11T23:14:59Z","description":"","id":"RY5UNCUMPJN5XKCT","order_id":"EmBmGt3zJD15QeO1dxzBTxMxtwfZY","url":"https://square.link/u/EXAMPLE","version":1}]}"##
            ),
            "ListPaymentLinksResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListPaymentRefundsResponse.self,
                ##"{"cursor":"5evquW1YswHoT4EoyUhzMmTsCnsSXBU9U0WJ4FU4623nrMQcocH0RGU6Up1YkwfiMcF59ood58EBTEGgzMTGHQJpocic7ExOL0NtrTXCeWcv0UJIJNk8eXb","refunds":[{"amount_money":{"amount":555,"currency":"USD"},"created_at":"2021-10-13T19:59:05.342Z","id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY_69MmgHubkLqx9wGhnmenRUHOaKitE6llfZuxcWYjGxd","location_id":"L88917AVBK2S5","order_id":"9ltv0bx5PuvGXUYHYHxYSKEqC3IZY","payment_id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","processing_fee":[{"amount_money":{"amount":-34,"currency":"USD"},"effective_at":"2021-10-13T21:34:35.000Z","type":"INITIAL"}],"reason":"Example Refund","status":"COMPLETED","updated_at":"2021-10-13T20:00:03.497Z"}]}"##
            ),
            "ListPaymentRefundsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListPaymentsResponse.self,
                ##"{"payments":[{"amount_money":{"amount":555,"currency":"USD"},"application_details":{"application_id":"sq0ids-Pw67AZAlLVB7hsRmwlJPuA","square_product":"VIRTUAL_TERMINAL"},"approved_money":{"amount":555,"currency":"USD"},"card_details":{"auth_result_code":"2Nkw7q","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":11,"exp_year":2022,"fingerprint":"sq-1-Hxim77tbdcbGejOejnoAklBVJed2YFLTmirfl8Q5XZzObTc8qY_U8RkwzoNL8dCEcQ","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2021-10-13T19:34:33.680Z","captured_at":"2021-10-13T19:34:34.340Z"},"cvv_status":"CVV_ACCEPTED","entry_method":"KEYED","statement_description":"SQ *EXAMPLE TEST GOSQ.C","status":"CAPTURED"},"created_at":"2021-10-13T19:34:33.524Z","delay_action":"CANCEL","delay_duration":"PT168H","delayed_until":"2021-10-20T19:34:33.524Z","employee_id":"TMoK_ogh6rH1o4dV","id":"bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","location_id":"L88917AVBK2S5","note":"Test Note","order_id":"d7eKah653Z579f3gVtjlxpSlmUcZY","processing_fee":[{"amount_money":{"amount":34,"currency":"USD"},"effective_at":"2021-10-13T21:34:35.000Z","type":"INITIAL"}],"receipt_number":"bP9m","receipt_url":"https://squareup.com/receipt/preview/bP9mAsEMYPUGjjGNaNO5ZDVyLhSZY","source_type":"CARD","status":"COMPLETED","team_member_id":"TMoK_ogh6rH1o4dV","total_money":{"amount":555,"currency":"USD"},"updated_at":"2021-10-13T19:34:37.261Z","version_token":"vguW2km0KpVCdAXZcNTZ438qg5LlVPTP4HO5OpiHNfa6o"}]}"##
            ),
            "ListPaymentsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListPayoutEntriesResponse.self,
                ##"{"cursor":"TbfI80z98Xc2LdApCyZ2NvCYLpkPurYLR16GRIttpMJ55mrSIMzHgtkcRQdT0mOnTtfHO","payout_entries":[{"effective_at":"2021-12-14T23:31:49Z","fee_amount_money":{"amount":-2,"currency_code":"USD"},"gross_amount_money":{"amount":-50,"currency_code":"USD"},"id":"poe_ZQWcw41d0SGJS6IWd4cSi8mKHk","net_amount_money":{"amount":-48,"currency_code":"USD"},"payout_id":"po_4d28e6c4-7dd5-4de4-8ec9-a059277646a6","type":"REFUND","type_refund_details":{"payment_id":"HVdG62HeMlti8YYf94oxrN","refund_id":"HVdG62HeMlti8YYf94oxrN_dR8Nztxg7umf94oxrN12Ji5r2KW14FAY"}},{"effective_at":"2021-12-14T23:31:49Z","fee_amount_money":{"amount":19,"currency_code":"USD"},"gross_amount_money":{"amount":100,"currency_code":"USD"},"id":"poe_EibbY9Ob1d0SGJS6IWd4cSiSi6wkaPk","net_amount_money":{"amount":81,"currency_code":"USD"},"payout_id":"po_4d28e6c4-7dd5-4de4-8ec9-a059277646a6","type":"CHARGE","type_charge_details":{"payment_id":"HVdG62H5K3291d0SGJS6IWd4cSi8YY"}}]}"##
            ),
            "ListPayoutEntriesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListPayoutsResponse.self,
                ##"{"cursor":"EMPCyStibo64hS8wLayZPp3oedR3AeEUNd3z7u6zphi72LQZFIEMbkKVvot9eefpU","payouts":[{"amount_money":{"amount":6259,"currency_code":"USD"},"arrival_date":"2022-03-29","created_at":"2022-03-29T16:12:31Z","destination":{"id":"ccof:ZPp3oedR3AeEUNd3z7","type":"CARD"},"end_to_end_id":"L2100000005","id":"po_b345d2c7-90b3-4f0b-a2aa-df1def7f8afc","location_id":"L88917AVBK2S5","payout_fee":[{"amount_money":{"amount":95,"currency_code":"USD"},"effective_at":"2022-03-29T16:12:31Z","type":"TRANSFER_FEE"}],"status":"PAID","type":"BATCH","updated_at":"2022-03-30T01:07:22.875Z","version":2},{"amount_money":{"amount":-103,"currency_code":"USD"},"arrival_date":"2022-03-24","created_at":"2022-03-24T03:07:09Z","destination":{"id":"bact:ZPp3oedR3AeEUNd3z7","type":"BANK_ACCOUNT"},"end_to_end_id":"L2100000006","id":"po_f3c0fb38-a5ce-427d-b858-52b925b72e45","location_id":"L88917AVBK2S5","status":"PAID","type":"BATCH","updated_at":"2022-03-24T03:07:09Z","version":1}]}"##
            ),
            "ListPayoutsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListSitesResponse.self,
                ##"{"sites":[{"created_at":"2020-10-28T13:22:51.000000Z","domain":"mysite2.square.site","id":"site_278075276488921835","is_published":false,"site_title":"My Second Site","updated_at":"2020-10-28T13:22:51.000000Z"},{"created_at":"2020-06-18T17:45:13.000000Z","domain":"mysite1.square.site","id":"site_102725345836253849","is_published":true,"site_title":"My First Site","updated_at":"2020-11-23T02:19:10.000000Z"}]}"##
            ),
            "ListSitesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListSubscriptionEventsResponse.self,
                ##"{"subscription_events":[{"effective_date":"2020-04-24","id":"06809161-3867-4598-8269-8aea5be4f9de","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","subscription_event_type":"START_SUBSCRIPTION"},{"effective_date":"2020-05-01","id":"f2736603-cd2e-47ec-8675-f815fff54f88","info":{"code":"CUSTOMER_NO_NAME","detail":"The customer with ID `V74BMG0GPS2KNCWJE1BTYJ37Y0` does not have a name on record."},"plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","subscription_event_type":"DEACTIVATE_SUBSCRIPTION"},{"effective_date":"2022-05-01","id":"b426fc85-6859-450b-b0d0-fe3a5d1b565f","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","subscription_event_type":"RESUME_SUBSCRIPTION"},{"effective_date":"2022-09-01","id":"09f14de1-2f53-4dae-9091-49aa53f83d01","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","subscription_event_type":"PAUSE_SUBSCRIPTION"},{"effective_date":"2022-12-01","id":"f28a73ac-1a1b-4b0f-8eeb-709a72945776","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","subscription_event_type":"RESUME_SUBSCRIPTION"},{"effective_date":"2023-04-01","id":"1eee8790-472d-4efe-8c69-8ad84e9cefe0","plan_variation_id":"02CD53CFA4d1498AFAD42","subscription_event_type":"PLAN_CHANGE"},{"effective_date":"2023-06-21","id":"a0c08083-5db0-4800-85c7-d398de4fbb6e","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","subscription_event_type":"STOP_SUBSCRIPTION"}]}"##
            ),
            "ListSubscriptionEventsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListTeamMemberBookingProfilesResponse.self,
                ##"{"errors":[],"team_member_booking_profiles":[{"display_name":"Sandbox Seller","is_bookable":true,"team_member_id":"TMXUrsBWWcHTt79t"},{"display_name":"Sandbox Staff","is_bookable":true,"team_member_id":"TMaJcbiRqPIGZuS9"}]}"##
            ),
            "ListTeamMemberBookingProfilesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListTeamMemberWagesResponse.self,
                ##"{"cursor":"2fofTniCgT0yIPAq26kmk0YyFQJZfbWkh73OOnlTHmTAx13NgED","team_member_wages":[{"hourly_rate":{"amount":3250,"currency":"USD"},"id":"pXS3qCv7BERPnEGedM4S8mhm","job_id":"jxJNN6eCJsLrhg5UFJrDWDGE","team_member_id":"33fJchumvVdJwxV0H6L9","tip_eligible":false,"title":"Manager"},{"hourly_rate":{"amount":2600,"currency":"USD"},"id":"rZduCkzYDUVL3ovh1sQgbue6","job_id":"gcbz15vKGnMKmaWJJ152kjim","team_member_id":"33fJchumvVdJwxV0H6L9","tip_eligible":true,"title":"Cook"},{"hourly_rate":{"amount":1600,"currency":"USD"},"id":"FxLbs5KpPUHa8wyt5ctjubDX","job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","team_member_id":"33fJchumvVdJwxV0H6L9","tip_eligible":true,"title":"Barista"},{"hourly_rate":{"amount":1700,"currency":"USD"},"id":"vD1wCgijMDR3cX5TPnu7VXto","job_id":"N4YKVLzFj3oGtNocqoYHYpW3","team_member_id":"33fJchumvVdJwxV0H6L9","tip_eligible":true,"title":"Cashier"}]}"##
            ),
            "ListTeamMemberWagesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListTransactionsResponse.self,
                ##"{"transactions":[{"created_at":"2016-01-20T22:57:56Z","id":"KnL67ZIwXCPtzOrqj0HrkxMF","location_id":"18YC4JDH91E1H","product":"EXTERNAL_API","reference_id":"some optional reference id","refunds":[{"additional_recipients":[{"amount_money":{"amount":100,"currency":"USD"},"description":"Application fees","location_id":"057P5VYJ4A5X1"}],"amount_money":{"amount":5000,"currency":"USD"},"created_at":"2016-01-20T22:59:20Z","id":"7a5RcVI0CxbOcJ2wMOkE","location_id":"18YC4JDH91E1H","processing_fee_money":{"amount":138,"currency":"USD"},"reason":"some reason why","status":"APPROVED","tender_id":"MtZRYYdDrYNQbOvV7nbuBvMF","transaction_id":"KnL67ZIwXCPtzOrqj0HrkxMF"}],"tenders":[{"additional_recipients":[{"amount_money":{"amount":20,"currency":"USD"},"description":"Application fees","location_id":"057P5VYJ4A5X1"}],"amount_money":{"amount":5000,"currency":"USD"},"card_details":{"card":{"card_brand":"VISA","last_4":"1111"},"entry_method":"KEYED","status":"CAPTURED"},"created_at":"2016-01-20T22:57:56Z","id":"MtZRYYdDrYNQbOvV7nbuBvMF","location_id":"18YC4JDH91E1H","note":"some optional note","processing_fee_money":{"amount":138,"currency":"USD"},"transaction_id":"KnL67ZIwXCPtzOrqj0HrkxMF","type":"CARD"}]}]}"##
            ),
            "ListTransactionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListWebhookEventTypesResponse.self,
                ##"{"event_types":["inventory.count.updated"],"metadata":[{"api_version_introduced":"2018-07-12","event_type":"inventory.count.updated","release_status":"PUBLIC"}]}"##
            ),
            "ListWebhookEventTypesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListWebhookSubscriptionsResponse.self,
                ##"{"subscriptions":[{"api_version":"2021-12-15","created_at":"2022-01-10 23:29:48 +0000 UTC","enabled":true,"event_types":["payment.created","payment.updated"],"id":"wbhk_b35f6b3145074cf9ad513610786c19d5","name":"Example Webhook Subscription","notification_url":"https://example-webhook-url.com","updated_at":"2022-01-10 23:29:48 +0000 UTC"}]}"##
            ),
            "ListWebhookSubscriptionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ListWorkweekConfigsResponse.self,
                ##"{"cursor":"2fofTniCgT0yIPAq26kmk0YyFQJZfbWkh73OOnlTHmTAx13NgED","workweek_configs":[{"created_at":"2016-02-04T00:58:24Z","id":"FY4VCAQN700GM","start_of_day_local_time":"10:00","start_of_week":"MON","updated_at":"2019-02-28T01:04:35Z","version":11}]}"##
            ),
            "ListWorkweekConfigsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ObtainTokenResponse.self,
                ##"{"access_token":"EAAl3ikZIe18J-2-cHlV2bL4-EaZHGoJUhtEBT7QA6-7AgwIHw8Xe1IoUvGsNxA","expires_at":"2025-04-03T18:31:06Z","merchant_id":"MLQW2MYBY81PZ","refresh_token":"EQAAl0OcByu3IYJYScGGg-8E5YNf0r0b6jCTCMy5nOcRZ4ok0wbWAL8vY3tZWNcc","short_lived":false,"token_type":"bearer"}"##
            ),
            "ObtainTokenResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.PauseSubscriptionResponse.self,
                ##"{"actions":[{"effective_date":"2023-11-17","id":"99b2439e-63f7-3ad5-95f7-ab2447a80673","type":"PAUSE"}],"subscription":{"card_id":"ccof:qy5x8hHGYsgLrp4Q4GB","created_at":"2023-06-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"56214fb2-cc85-47a1-93bc-44f3766bb56f","location_id":"S8GWD5R9QB376","phases":[{"order_template_id":"U2NaowWxzXwpsZU697x7ZHOAnCNZY","ordinal":0,"plan_phase_uid":"X2Q2AONPB3RB64Y27S25QCZP","uid":"873451e0-745b-4e87-ab0b-c574933fe616"}],"plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","source":{"name":"My Application"},"start_date":"2023-06-20","status":"ACTIVE","timezone":"America/Los_Angeles","version":1}}"##
            ),
            "PauseSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.PayOrderResponse.self,
                ##"{"order":{"closed_at":"2019-08-06T02:47:37.140Z","created_at":"2019-08-06T02:47:35.693Z","id":"lgwOlEityYPJtcuvKTVKT1pA986YY","line_items":[{"base_price_money":{"amount":500,"currency":"USD"},"gross_sales_money":{"amount":500,"currency":"USD"},"name":"Item 1","quantity":"1","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":500,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"QW6kofLHJK7JEKMjlSVP5C"},{"base_price_money":{"amount":750,"currency":"USD"},"gross_sales_money":{"amount":1500,"currency":"USD"},"name":"Item 2","quantity":"2","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":1500,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"zhw8MNfRGdFQMI2WE1UBJD"}],"location_id":"P3CCK6HSNDAS7","net_amounts":{"discount_money":{"amount":0,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":0,"currency":"USD"},"tip_money":{"amount":0,"currency":"USD"},"total_money":{"amount":2000,"currency":"USD"}},"source":{"name":"Source Name"},"state":"COMPLETED","tenders":[{"amount_money":{"amount":1000,"currency":"USD"},"card_details":{"card":{"card_brand":"VISA","exp_month":2,"exp_year":2022,"fingerprint":"sq-1-n_BL15KP87ClDa4-h2nXOI0fp5VnxNH6hfhzqhptTfAgxgLuGFcg6jIPngDz4IkkTQ","last_4":"1111"},"entry_method":"KEYED","status":"CAPTURED"},"created_at":"2019-08-06T02:47:36.293Z","id":"EnZdNAlWCmfh6Mt5FMNST1o7taB","location_id":"P3CCK6HSNDAS7","payment_id":"EnZdNAlWCmfh6Mt5FMNST1o7taB","transaction_id":"lgwOlEityYPJtcuvKTVKT1pA986YY","type":"CARD"},{"amount_money":{"amount":1000,"currency":"USD"},"card_details":{"card":{"card_brand":"VISA","exp_month":2,"exp_year":2022,"fingerprint":"sq-1-n_BL15KP87ClDa4-h2nXOI0fp5VnxNH6hfhzqhptTfAgxgLuGFcg6jIPngDz4IkkTQ","last_4":"1111"},"entry_method":"KEYED","status":"CAPTURED"},"created_at":"2019-08-06T02:47:36.809Z","id":"0LRiVlbXVwe8ozu4KbZxd12mvaB","location_id":"P3CCK6HSNDAS7","payment_id":"0LRiVlbXVwe8ozu4KbZxd12mvaB","transaction_id":"lgwOlEityYPJtcuvKTVKT1pA986YY","type":"CARD"}],"total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":2000,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"updated_at":"2019-08-06T02:47:37.140Z","version":4}}"##
            ),
            "PayOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.PublishInvoiceResponse.self,
                ##"{"invoice":{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"created_at":"2020-06-18T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","reminders":[{"message":"Your invoice is due tomorrow","relative_scheduled_days":-1,"status":"PENDING","uid":"beebd363-e47f-4075-8785-c235aaa7df11"}],"request_type":"BALANCE","tipping_enabled":true,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"public_url":"https://squareup.com/pay-invoice/invtmp:5e22a2c2-47c1-46d6-b061-808764dfe2b9","sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"SCHEDULED","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2020-06-18T18:23:11Z","version":1}}"##
            ),
            "PublishInvoiceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.PublishScheduledShiftResponse.self,
                ##"{"scheduled_shift":{"created_at":"2019-02-25T03:11:00-05:00","draft_shift_details":{"end_at":"2019-01-25T13:11:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Dont forget to prep the vegetables","start_at":"2019-01-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"id":"K0YH4CV5462JB","published_shift_details":{"end_at":"2019-01-25T13:11:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Dont forget to prep the vegetables","start_at":"2019-01-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"updated_at":"2019-02-25T03:11:00-05:00","version":2}}"##
            ),
            "PublishScheduledShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ReceiveTransferOrderResponse.self,
                ##"{"transfer_order":{"completed_at":"2025-01-15T10:55:00Z","created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-09T05:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"1","quantity_damaged":"1","quantity_ordered":"5","quantity_pending":"0","quantity_received":"3","uid":"1"},{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_002","quantity_canceled":"1","quantity_damaged":"0","quantity_ordered":"3","quantity_pending":"0","quantity_received":"2","uid":"2"}],"notes":"Example transfer order for inventory redistribution between locations","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"COMPLETED","tracking_number":"TRACK123456789","updated_at":"2025-01-15T10:55:00Z","version":1753118667248}}"##
            ),
            "ReceiveTransferOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RedeemLoyaltyRewardResponse.self,
                ##"{"event":{"created_at":"2020-05-08T21:56:00Z","id":"67377a6e-dbdc-369d-aa16-2e7ed422e71f","location_id":"P034NEENMD09F","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","redeem_reward":{"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","reward_id":"9f18ac21-233a-31c3-be77-b45840f5a810"},"source":"LOYALTY_API","type":"REDEEM_REWARD"}}"##
            ),
            "RedeemLoyaltyRewardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RefundPaymentResponse.self,
                ##"{"refund":{"amount_money":{"amount":1000,"currency":"USD"},"app_fee_money":{"amount":10,"currency":"USD"},"created_at":"2021-10-13T21:23:19.116Z","id":"R2B3Z8WMVt3EAmzYWLZvz7Y69EbZY_KlWP8IC1557ddwc9QWTKrCVU6m0JXDz15R2Qym5eQfR","location_id":"L88917AVBK2S5","order_id":"1JLEUZeEooAIX8HMqm9kvWd69aQZY","payment_id":"R2B3Z8WMVt3EAmzYWLZvz7Y69EbZY","reason":"Example","status":"PENDING","updated_at":"2021-10-13T21:23:19.508Z"}}"##
            ),
            "RefundPaymentResponse"
        )
        #expect(try Self.roundTrips(Square.RegisterDomainResponse.self, ##"{"status":"VERIFIED"}"##), "RegisterDomainResponse")
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 201 to 225 are read and written`() throws {
        #expect(try Self.roundTrips(Square.RemoveGroupFromCustomerResponse.self, ##"{}"##), "RemoveGroupFromCustomerResponse")
        #expect(
            try Self.roundTrips(
                Square.RestoreInventoryAdjustmentReasonResponse.self,
                ##"{"adjustment_reason":{"created_at":"2026-07-15T18:24:31.000Z","direction":"DECREASE","id":{"custom_reason_id":"R5BX3PDCZ6EXAMPLE","type":"CUSTOM"},"is_deleted":false,"name":"Charitable donation","updated_at":"2026-07-15T19:07:12.000Z"},"errors":[]}"##
            ),
            "RestoreInventoryAdjustmentReasonResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.ResumeSubscriptionResponse.self,
                ##"{"actions":[{"effective_date":"2023-09-01","id":"18ff74f4-3da4-30c5-929f-7d6fca84f115","type":"RESUME"}],"subscription":{"card_id":"ccof:qy5x8hHGYsgLrp4Q4GB","created_at":"2023-06-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"56214fb2-cc85-47a1-93bc-44f3766bb56f","location_id":"S8GWD5R9QB376","phases":[{"order_template_id":"U2NaowWxzXwpsZU697x7ZHOAnCNZY","ordinal":0,"plan_phase_uid":"X2Q2AONPB3RB64Y27S25QCZP","uid":"873451e0-745b-4e87-ab0b-c574933fe616"}],"plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","source":{"name":"My Application"},"start_date":"2023-06-20","status":"ACTIVE","timezone":"America/Los_Angeles","version":1}}"##
            ),
            "ResumeSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveBookingCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-11-16T15:27:30Z","description":"The favorite shampoo of the customer.","key":"favoriteShampoo","name":"Favorite shampoo","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-11-16T15:27:30Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"},"errors":[]}"##
            ),
            "RetrieveBookingCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveBookingCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2022-11-16T15:50:27Z","key":"favoriteShampoo","updated_at":"2022-11-16T15:50:27Z","value":"Dune","version":1,"visibility":"VISIBILITY_READ_ONLY"},"errors":[]}"##
            ),
            "RetrieveBookingCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveBookingResponse.self,
                ##"{"booking":{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"created_at":"2020-10-28T15:47:41Z","customer_id":"EX2QSVGTZN4K1E5QE1CBFNVQ8M","customer_note":"","id":"zkras0xv0xwswx","location_id":"LEQHH0YY8B42M","seller_note":"","start_at":"2020-11-26T13:00:00Z","status":"ACCEPTED","updated_at":"2020-10-28T15:49:25Z","version":1},"errors":[]}"##
            ),
            "RetrieveBookingResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveBusinessBookingProfileResponse.self,
                ##"{"business_booking_profile":{"allow_user_cancel":true,"booking_enabled":true,"booking_policy":"ACCEPT_ALL","business_appointment_settings":{"alignment_time":"HALF_HOURLY","any_team_member_booking_enabled":true,"cancellation_fee_money":{"currency":"USD"},"cancellation_policy":"CUSTOM_POLICY","location_types":["BUSINESS_LOCATION"],"max_booking_lead_time_seconds":31536000,"min_booking_lead_time_seconds":0,"multiple_service_booking_enabled":true,"skip_booking_flow_staff_selection":false},"created_at":"2020-09-10T21:40:38Z","customer_timezone_choice":"CUSTOMER_CHOICE","seller_id":"MLJQYZZRM0D3Y"},"errors":[]}"##
            ),
            "RetrieveBusinessBookingProfileResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCardResponse.self,
                ##"{"card":{"billing_address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"bin":"411111","card_brand":"VISA","card_type":"CREDIT","cardholder_name":"Amelia Earhart","customer_id":"VDKXEEKPJN48QDG3BGGFAK05P8","enabled":true,"exp_month":11,"exp_year":2022,"fingerprint":"ex-p-cs80EK9Flz7LsCMv-szbptQ_ssAGrhemzSTsPFgt9nzyE6t7okiLIQc-qw_quqKX4Q","hsa_fsa":false,"id":"ccof:uIbfJXhXETSP197M3GB","last_4":"1111","merchant_id":"6SSW7HV8K2ST5","prepaid_type":"NOT_PREPAID","reference_id":"user-id-1","version":1}}"##
            ),
            "RetrieveCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCashDrawerShiftResponse.self,
                ##"{"cash_drawer_shift":{"cash_paid_in_money":{"amount":10000,"currency":"USD"},"cash_paid_out_money":{"amount":-10000,"currency":"USD"},"cash_payment_money":{"amount":100,"currency":"USD"},"cash_refunds_money":{"amount":-100,"currency":"USD"},"closed_at":"2019-11-22T00:44:49.000Z","closed_cash_money":{"amount":9970,"currency":"USD"},"closing_team_member_id":"","description":"Misplaced some change","device":{"name":"My iPad"},"ended_at":"2019-11-22T00:44:49.000Z","ending_team_member_id":"","expected_cash_money":{"amount":10000,"currency":"USD"},"id":"DCC99978-09A6-4926-849F-300BE9C5793A","opened_at":"2019-11-22T00:42:54.000Z","opened_cash_money":{"amount":10000,"currency":"USD"},"opening_team_member_id":"","state":"CLOSED"}}"##
            ),
            "RetrieveCashDrawerShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCatalogObjectResponse.self,
                ##"{"object":{"id":"W62UWFY35CWMYGVWK6TWJDNI","is_deleted":false,"item_data":{"categories":[{"id":"BJNQCF2FJ6S6UIDT65ABHLRX","ordinal":0}],"description":"Hot Leaf Juice","name":"Tea","tax_ids":["HURXQOOAIC4IZSI2BEXQRYFY"],"variations":[{"id":"2TZFAOHWGG7PAK2QEXWYPZSP","is_deleted":false,"item_variation_data":{"item_id":"W62UWFY35CWMYGVWK6TWJDNI","name":"Mug","ordinal":0,"price_money":{"amount":150,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878}]},"present_at_all_locations":true,"type":"ITEM","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878},"related_objects":[{"category_data":{"name":"Beverages"},"id":"BJNQCF2FJ6S6UIDT65ABHLRX","is_deleted":false,"present_at_all_locations":true,"type":"CATEGORY","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878},{"id":"HURXQOOAIC4IZSI2BEXQRYFY","is_deleted":false,"present_at_all_locations":true,"tax_data":{"calculation_phase":"TAX_SUBTOTAL_PHASE","enabled":true,"inclusion_type":"ADDITIVE","name":"Sales Tax","percentage":"5.0"},"type":"TAX","updated_at":"2016-11-16T22:25:24.878Z","version":1479335124878}]}"##
            ),
            "RetrieveCatalogObjectResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveChannelResponse.self,
                ##"{"channel":{"created_at":"2022-10-25T16:27:00Z","id":"CH_9C03D0B59","merchant_id":"ML64FACEA","name":"Contoso Fulfillment Application","reference":{"id":"OA_9C03D0444","type":"OAUTH_APPLICATION"},"status":"ACTIVE","updated_at":"2022-10-25T16:48:00Z","version":1}}"##
            ),
            "RetrieveChannelResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCustomerCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-04-26T15:27:30Z","description":"The favorite movie of the customer.","key":"favoritemovie","name":"Favorite Movie","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-04-26T15:27:30Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "RetrieveCustomerCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCustomerCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2022-04-26T15:50:27Z","key":"favoritemovie","updated_at":"2022-04-26T15:50:27Z","value":"Dune","version":1,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "RetrieveCustomerCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCustomerGroupResponse.self,
                ##"{"group":{"created_at":"2020-04-13T21:54:57.863Z","id":"2TAT3CMH4Q0A9M87XJZED0WMR3","name":"Loyal Customers","updated_at":"2020-04-13T21:54:58Z"}}"##
            ),
            "RetrieveCustomerGroupResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCustomerResponse.self,
                ##"{"customer":{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2016-03-23T20:21:54.859Z","creation_source":"THIRD_PARTY","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","group_ids":["545AXB44B4XXWMVQ4W8SBT3HHF"],"id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","note":"a customer","phone_number":"+1-212-555-4240","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID","segment_ids":["1KB9JE5EGJXCW.REACHABLE"],"updated_at":"2016-03-23T20:21:54.859Z","version":1}}"##
            ),
            "RetrieveCustomerResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveCustomerSegmentResponse.self,
                ##"{"segment":{"created_at":"2020-01-09T19:33:24.469Z","id":"GMNXRZVEXNQDF.CHURN_RISK","name":"Lapsed","updated_at":"2020-04-13T23:01:13Z"}}"##
            ),
            "RetrieveCustomerSegmentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveDisputeEvidenceResponse.self,
                ##"{"evidence":{"dispute_id":"bVTprrwk0gygTLZ96VX1oB","evidence_file":{"filename":"customer-interaction.jpg","filetype":"image/jpeg"},"evidence_type":"CARDHOLDER_COMMUNICATION","id":"TOomLInj6iWmP3N8qfCXrB","uploaded_at":"2022-05-18T16:01:10.000Z"}}"##
            ),
            "RetrieveDisputeEvidenceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveDisputeResponse.self,
                ##"{"dispute":{"amount_money":{"amount":2500,"currency":"USD"},"brand_dispute_id":"100000809947","card_brand":"VISA","created_at":"2022-06-29T18:45:22.265Z","disputed_payment":{"payment_id":"zhyh1ch64kRBrrlfVhwjCEjZWzNZY"},"due_at":"2022-07-13T00:00:00.000Z","id":"XDgyFu7yo1E2S5lQGGpYn","location_id":"L1HN3ZMQK64X9","reason":"NO_KNOWLEDGE","reported_at":"2022-06-29T00:00:00.000Z","state":"ACCEPTED","updated_at":"2022-07-07T19:14:42.650Z","version":2}}"##
            ),
            "RetrieveDisputeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveGiftCardFromGANResponse.self,
                ##"{"gift_card":{"balance_money":{"amount":5000,"currency":"USD"},"created_at":"2021-05-20T22:26:54.000Z","gan":"7783320001001635","gan_source":"SQUARE","id":"gftc:6944163553804e439d89adb47caf806a","state":"ACTIVE","type":"DIGITAL"}}"##
            ),
            "RetrieveGiftCardFromGANResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveGiftCardFromNonceResponse.self,
                ##"{"gift_card":{"balance_money":{"amount":5000,"currency":"USD"},"created_at":"2021-05-20T22:26:54.000Z","gan":"7783320001001635","gan_source":"SQUARE","id":"gftc:6944163553804e439d89adb47caf806a","state":"ACTIVE","type":"DIGITAL"}}"##
            ),
            "RetrieveGiftCardFromNonceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveGiftCardResponse.self,
                ##"{"gift_card":{"balance_money":{"amount":1000,"currency":"USD"},"created_at":"2021-05-20T22:26:54.000Z","gan":"7783320001001635","gan_source":"SQUARE","id":"gftc:00113070ba5745f0b2377c1b9570cb03","state":"ACTIVE","type":"DIGITAL"}}"##
            ),
            "RetrieveGiftCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveInventoryAdjustmentReasonResponse.self,
                ##"{"adjustment_reason":{"created_at":"2026-07-15T18:24:31.000Z","direction":"DECREASE","id":{"custom_reason_id":"R5BX3PDCZ6EXAMPLE","type":"CUSTOM"},"is_deleted":false,"name":"Donated to charity","updated_at":"2026-07-15T18:24:31.000Z"},"errors":[]}"##
            ),
            "RetrieveInventoryAdjustmentReasonResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveInventoryAdjustmentResponse.self,
                ##"{"adjustment":{"catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","created_at":"2016-11-17T13:02:15.142Z","from_state":"IN_STOCK","id":"UDMOEO78BG6GYWA2XDRYX3KB","location_id":"C6W5YS5QM06F5","occurred_at":"2016-11-16T25:44:22.837Z","quantity":"7","reference_id":"4a366069-4096-47a2-99a5-0084ac879509","source":{"application_id":"416ff29c-86c4-4feb-b58c-9705f21f3ea0","name":"Square Point of Sale 4.37","product":"SQUARE_POS"},"team_member_id":"LRK57NSQ5X7PUD05","to_state":"SOLD","total_price_money":{"amount":4550,"currency":"USD"}},"errors":[]}"##
            ),
            "RetrieveInventoryAdjustmentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveInventoryChangesResponse.self,
                ##"{"changes":[{"adjustment":{"catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","created_at":"2016-11-16T22:25:24.878Z","from_state":"IN_STOCK","id":"OJKJIUANKLMLQANZADNPLKAD","location_id":"C6W5YS5QM06F5","occurred_at":"2016-11-16T22:25:24.878Z","quantity":"3","reference_id":"d8207693-168f-4b44-a2fd-a7ff533ddd26","source":{"application_id":"416ff29c-86c4-4feb-b58c-9705f21f3ea0","name":"Square Point of Sale 4.37","product":"SQUARE_POS"},"team_member_id":"AV7YRCGI2H1J5NQ8E1XIZCNA","to_state":"SOLD","total_price_money":{"amount":5000,"currency":"USD"},"transaction_id":"5APV6JYK1SNCZD11AND2RX1Z"},"type":"ADJUSTMENT"}],"errors":[]}"##
            ),
            "RetrieveInventoryChangesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveInventoryCountResponse.self,
                ##"{"counts":[{"calculated_at":"2016-11-16T22:28:01.223Z","catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","location_id":"C6W5YS5QM06F5","quantity":"22","state":"IN_STOCK"}],"errors":[]}"##
            ),
            "RetrieveInventoryCountResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 226 to 250 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.RetrieveInventoryPhysicalCountResponse.self,
                ##"{"count":{"catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","created_at":"2016-11-16T22:25:24.878Z","id":"ANZADNPLKADOJKJIUANKLMLQ","location_id":"C6W5YS5QM06F5","occurred_at":"2016-11-16T22:25:24.878Z","quantity":"15","reference_id":"f857ec37-f9a0-4458-8e23-5b5e0bea4e53","source":{"application_id":"416ff29c-86c4-4feb-b58c-9705f21f3ea0","name":"Square Point of Sale 4.37","product":"SQUARE_POS"},"state":"IN_STOCK","team_member_id":"LRK57NSQ5X7PUD05"},"errors":[]}"##
            ),
            "RetrieveInventoryPhysicalCountResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveJobResponse.self,
                ##"{"job":{"created_at":"2021-06-11T22:55:45Z","id":"1yJlHapkseYnNPETIU1B","is_tip_eligible":true,"title":"Cashier 1","updated_at":"2021-06-11T22:55:45Z","version":2}}"##
            ),
            "RetrieveJobResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLocationBookingProfileResponse.self,
                ##"{"errors":[],"location_booking_profile":{"booking_enabled":true,"booking_site_url":"https://square.site/book/L3HETDGYQ4A2C/prod-business","location_id":"L3HETDGYQ4A2C"}}"##
            ),
            "RetrieveLocationBookingProfileResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLocationCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-12-02T19:06:36.559Z","description":"Bestselling item at location","key":"bestseller","name":"Bestseller","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-12-02T19:06:36.559Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "RetrieveLocationCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLocationCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2023-01-09T19:02:58.647Z","key":"bestseller","updated_at":"2023-01-09T19:21:04.551Z","value":"hot cocoa","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "RetrieveLocationCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLocationResponse.self,
                ##"{"location":{"address":{"address_line_1":"123 Main St","administrative_district_level_1":"CA","country":"US","locality":"San Francisco","postal_code":"94114"},"business_name":"Jet Fuel Coffee","capabilities":["CREDIT_CARD_PROCESSING"],"country":"US","created_at":"2016-09-19T17:33:12Z","currency":"USD","id":"18YC4JDH91E1H","language_code":"en-US","merchant_id":"3MYCJG5GVYQ8Q","name":"Grant Park","phone_number":"+1 650-354-7217","status":"ACTIVE","timezone":"America/Los_Angeles"}}"##
            ),
            "RetrieveLocationResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLocationSettingsResponse.self,
                ##"{"location_settings":{"branding":{"button_color":"#ffffff","button_shape":"ROUNDED","header_type":"FRAMED_LOGO"},"customer_notes_enabled":true,"location_id":"LOCATION_ID_1","policies":[{"description":"This is my Return Policy","title":"Return Policy","uid":"POLICY_ID_1"}],"tipping":{"default_percent":15,"default_whole_amount_money":{"amount":100,"currency":"USD"},"percentages":[10,15,20],"smart_tipping_enabled":true,"whole_amounts":[{"amount":1000,"currency":"USD"},{"amount":1500,"currency":"USD"},{"amount":2000,"currency":"USD"}]},"updated_at":"2022-06-16T22:25:35Z"}}"##
            ),
            "RetrieveLocationSettingsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLoyaltyAccountResponse.self,
                ##"{"loyalty_account":{"balance":10,"created_at":"2020-05-08T21:44:32Z","customer_id":"Q8002FAM9V1EZ0ADB2T5609X6NET1H0","id":"79b807d2-d786-46a9-933b-918028d7a8c5","lifetime_points":20,"mapping":{"created_at":"2020-05-08T21:44:32Z","id":"66aaab3f-da99-49ed-8b19-b87f851c844f","phone_number":"+14155551234"},"program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","updated_at":"2020-05-08T21:44:32Z"}}"##
            ),
            "RetrieveLoyaltyAccountResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLoyaltyPromotionResponse.self,
                ##"{"loyalty_promotion":{"available_time":{"start_date":"2022-08-16","time_periods":["BEGIN:VEVENT\nDTSTART:20220816T160000\nDURATION:PT2H\nRRULE:FREQ=WEEKLY;BYDAY=TU\nEND:VEVENT"]},"created_at":"2022-08-16T08:38:54Z","id":"loypromo_f0f9b849-725e-378d-b810-511237e07b67","incentive":{"points_multiplier_data":{"multiplier":"3.000","points_multiplier":3},"type":"POINTS_MULTIPLIER"},"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","minimum_spend_amount_money":{"amount":2000,"currency":"USD"},"name":"Tuesday Happy Hour Promo","qualifying_item_variation_ids":["CJ3RYL56ITAKMD4VRCM7XERS","AT3RYLR3TUA9C34VRCB7X5RR"],"status":"ACTIVE","trigger_limit":{"interval":"DAY","times":1},"updated_at":"2022-08-16T08:38:54Z"}}"##
            ),
            "RetrieveLoyaltyPromotionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveLoyaltyRewardResponse.self,
                ##"{"reward":{"created_at":"2020-05-08T21:55:42Z","id":"9f18ac21-233a-31c3-be77-b45840f5a810","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","points":10,"redeemed_at":"2020-05-08T21:56:00Z","reward_tier_id":"e1b39225-9da5-43d1-a5db-782cdd8ad94f","status":"REDEEMED","updated_at":"2020-05-08T21:56:00Z"}}"##
            ),
            "RetrieveLoyaltyRewardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveMerchantCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2023-05-05T19:06:36.559Z","description":"This is the other name this merchant goes by.","key":"alternative_seller_name","name":"Alternative Merchant Name","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2023-05-05T19:06:36.559Z","version":1,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "RetrieveMerchantCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveMerchantCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2023-05-06T19:02:58.647Z","key":"alternative_seller_name","updated_at":"2023-05-06T19:21:04.551Z","value":"Ultimate Sneaker Store","version":2,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "RetrieveMerchantCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveMerchantResponse.self,
                ##"{"merchant":{"business_name":"Apple A Day","country":"US","created_at":"2021-12-10T19:25:52.484Z","currency":"USD","id":"DM7VKY8Q63GNP","language_code":"en-US","main_location_id":"9A65CGC72ZQG1","status":"ACTIVE"}}"##
            ),
            "RetrieveMerchantResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveMerchantSettingsResponse.self,
                ##"{"merchant_settings":{"merchant_id":"MERCHANT_ID","payment_methods":{"afterpay_clearpay":{"enabled":true,"item_eligibility_range":{"max":{"amount":10000,"currency":"USD"},"min":{"amount":100,"currency":"USD"}},"order_eligibility_range":{"max":{"amount":10000,"currency":"USD"},"min":{"amount":100,"currency":"USD"}}},"apple_pay":{"enabled":true},"cash_app_pay":{"enabled":true},"google_pay":{"enabled":true}},"updated_at":"2022-06-16T22:25:35Z"}}"##
            ),
            "RetrieveMerchantSettingsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveOrderCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-10-06T16:53:23.141Z","description":"The number of people seated at a table","key":"cover-count","name":"Cover count","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-10-06T16:53:23.141Z","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "RetrieveOrderCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveOrderCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2022-11-22T21:27:33.429Z","key":"cover-count","updated_at":"2022-11-22T21:28:35.721Z","value":"6","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "RetrieveOrderCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveOrderResponse.self,
                ##"{"order":{"created_at":"2020-05-18T16:30:49.614Z","discounts":[{"applied_money":{"amount":550,"currency":"USD"},"name":"50% Off","percentage":"50","scope":"ORDER","type":"FIXED_PERCENTAGE","uid":"zGsRZP69aqSSR9lq9euSPB"}],"id":"CAISENgvlJ6jLWAzERDzjyHVybY","line_items":[{"applied_discounts":[{"applied_money":{"amount":250,"currency":"USD"},"discount_uid":"zGsRZP69aqSSR9lq9euSPB","uid":"9zr9S4dxvPAixvn0lpa1VC"}],"base_price_money":{"amount":500,"currency":"USD"},"gross_sales_money":{"amount":500,"currency":"USD"},"name":"Item 1","quantity":"1","total_discount_money":{"amount":250,"currency":"USD"},"total_money":{"amount":250,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"ULkg0tQTRK2bkU9fNv3IJD","variation_total_price_money":{"amount":500,"currency":"USD"}},{"applied_discounts":[{"applied_money":{"amount":300,"currency":"USD"},"discount_uid":"zGsRZP69aqSSR9lq9euSPB","uid":"qa8LwwZK82FgSEkQc2HYVC"}],"base_price_money":{"amount":300,"currency":"USD"},"gross_sales_money":{"amount":600,"currency":"USD"},"name":"Item 2","quantity":"2","total_discount_money":{"amount":300,"currency":"USD"},"total_money":{"amount":300,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"mumY8Nun4BC5aKe2yyx5a","variation_total_price_money":{"amount":600,"currency":"USD"}}],"location_id":"D7AVYMEAPJ3A3","net_amounts":{"discount_money":{"amount":550,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":0,"currency":"USD"},"tip_money":{"amount":0,"currency":"USD"},"total_money":{"amount":550,"currency":"USD"}},"state":"OPEN","total_discount_money":{"amount":550,"currency":"USD"},"total_money":{"amount":550,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"total_tip_money":{"amount":0,"currency":"USD"},"updated_at":"2020-05-18T16:30:49.614Z","version":1}}"##
            ),
            "RetrieveOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrievePaymentLinkResponse.self,
                ##"{"payment_link":{"created_at":"2022-04-26T00:10:29Z","id":"LLO5Q3FRCFICDB4B","long_url":"https://checkout.square.site/EXAMPLE","order_id":"4uKASDATqSd1QQ9jV86sPhMdVEbSJc4F","url":"https://square.link/u/EXAMPLE","version":1}}"##
            ),
            "RetrievePaymentLinkResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveScheduledShiftResponse.self,
                ##"{"scheduled_shift":{"created_at":"2019-02-25T03:11:00-05:00","draft_shift_details":{"end_at":"2019-03-25T13:18:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Don't forget to prep the vegetables","start_at":"2019-03-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"id":"K0YH4CV5462JB","updated_at":"2019-02-25T03:11:15-05:00","version":2}}"##
            ),
            "RetrieveScheduledShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveSnippetResponse.self,
                ##"{"snippet":{"content":"<script>var js = 1;</script>","created_at":"2021-03-11T25:40:09.000000Z","id":"snippet_5d178150-a6c0-11eb-a9f1-437e6a2881e7","site_id":"site_278075276488921835","updated_at":"2021-03-11T25:40:09.000000Z"}}"##
            ),
            "RetrieveSnippetResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveSubscriptionResponse.self,
                ##"{"subscription":{"card_id":"ccof:IkWfpLj4tNHMyFii3GB","charged_through_date":"2023-11-20","created_at":"2022-07-27T21:53:10Z","customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","id":"8151fc89-da15-4eb9-a685-1a70883cebfc","invoice_ids":["inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","inv:0-ChrcX_i3sNmfsHTGKhI4Wg2mceA"],"location_id":"S8GWD5R9QB376","paid_until_date":"2024-08-01","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","price_override_money":{"amount":25000,"currency":"USD"},"source":{"name":"My Application"},"start_date":"2022-07-27","status":"ACTIVE","timezone":"America/Los_Angeles"}}"##
            ),
            "RetrieveSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveTeamMemberBookingProfileResponse.self,
                ##"{"errors":[],"team_member_booking_profile":{"display_name":"Sandbox Staff","is_bookable":true,"team_member_id":"TMaJcbiRqPIGZuS9"}}"##
            ),
            "RetrieveTeamMemberBookingProfileResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveTeamMemberResponse.self,
                ##"{"team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["GA2Y9HSJ8KRYT","YSGH2WBKG94QZ"]},"created_at":"2021-06-11T22:55:45Z","email_address":"joe_doe@example.com","family_name":"Doe","given_name":"Joe","id":"1yJlHapkseYnNPETIU1B","is_owner":false,"phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE","updated_at":"2021-06-15T17:38:05Z","wage_setting":{"created_at":"2021-06-11T22:55:45Z","is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"hourly_rate":{"amount":1443,"currency":"USD"},"job_id":"FjS8x95cqHiMenw4f1NAUH4P","job_title":"Manager","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":2000,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"1yJlHapkseYnNPETIU1B","updated_at":"2021-06-11T22:55:45Z","version":1}}}"##
            ),
            "RetrieveTeamMemberResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveTimecardResponse.self,
                ##"{"timecard":{"breaks":[{"break_type_id":"92EPDRQKJ5088","end_at":"2019-02-23T20:00:00-05:00","expected_duration":"PT1H","id":"M9BBKEPQAQD2T","is_paid":true,"name":"Lunch Break","start_at":"2019-02-23T19:00:00-05:00"}],"created_at":"2019-02-27T00:12:12Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"end_at":"2019-02-23T21:00:00-05:00","id":"T35HMQSN89SV4","location_id":"PAA1RJZZKXBFG","start_at":"2019-02-23T18:00:00-05:00","status":"CLOSED","team_member_id":"D71KRMQof6cXGUW0aAv7","timezone":"America/New_York","updated_at":"2019-02-27T00:12:12Z","version":1,"wage":{"hourly_rate":{"amount":1457,"currency":"USD"},"job_id":"N4YKVLzFj3oGtNocqoYHYpW3","tip_eligible":true,"title":"Cashier"}}}"##
            ),
            "RetrieveTimecardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveTokenStatusResponse.self,
                ##"{"client_id":"CLIENT_ID","expires_at":"2022-10-14T14:44:00Z","merchant_id":"MERCHANT_ID","scopes":["PAYMENTS_READ","PAYMENTS_WRITE"]}"##
            ),
            "RetrieveTokenStatusResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 251 to 275 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.RetrieveTransactionResponse.self,
                ##"{"transaction":{"created_at":"2016-03-10T22:57:56Z","id":"KnL67ZIwXCPtzOrqj0HrkxMF","location_id":"18YC4JDH91E1H","product":"EXTERNAL_API","reference_id":"some optional reference id","tenders":[{"additional_recipients":[{"amount_money":{"amount":20,"currency":"USD"},"description":"Application fees","location_id":"057P5VYJ4A5X1"}],"amount_money":{"amount":5000,"currency":"USD"},"card_details":{"card":{"card_brand":"VISA","last_4":"1111"},"entry_method":"KEYED","status":"CAPTURED"},"created_at":"2016-03-10T22:57:56Z","id":"MtZRYYdDrYNQbOvV7nbuBvMF","location_id":"18YC4JDH91E1H","note":"some optional note","processing_fee_money":{"amount":138,"currency":"USD"},"transaction_id":"KnL67ZIwXCPtzOrqj0HrkxMF","type":"CARD"}]}}"##
            ),
            "RetrieveTransactionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveTransferOrderResponse.self,
                ##"{"transfer_order":{"created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-09T05:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"5","quantity_pending":"5","quantity_received":"0","uid":"1"},{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_002","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"3","quantity_pending":"3","quantity_received":"0","uid":"2"}],"notes":"Example transfer order for inventory redistribution between locations","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"STARTED","tracking_number":"TRACK123456789","updated_at":"2025-01-15T10:35:00Z","version":1753117449752}}"##
            ),
            "RetrieveTransferOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveVendorResponse.self,
                ##"{"vendor":{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Joe's Fresh Seafood","note":"a vendor","status":"ACTIVE","updated_at":"2022-03-16T10:21:54.859Z","version":1}}"##
            ),
            "RetrieveVendorResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveWageSettingResponse.self,
                ##"{"wage_setting":{"created_at":"2020-06-11T23:01:21+00:00","is_overtime_exempt":false,"job_assignments":[{"annual_rate":{"amount":4500000,"currency":"USD"},"hourly_rate":{"amount":2164,"currency":"USD"},"job_title":"Manager","pay_type":"SALARY","weekly_hours":40}],"team_member_id":"1yJlHapkseYnNPETIU1B","updated_at":"2020-06-11T23:01:21+00:00","version":1}}"##
            ),
            "RetrieveWageSettingResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.RetrieveWebhookSubscriptionResponse.self,
                ##"{"subscription":{"api_version":"2021-12-15","created_at":"2022-01-10 23:29:48 +0000 UTC","enabled":true,"event_types":["payment.created","payment.updated"],"id":"wbhk_b35f6b3145074cf9ad513610786c19d5","name":"Example Webhook Subscription","notification_url":"https://example-webhook-url.com","signature_key":"1k9bIJKCeTmSQwyagtNRLg","updated_at":"2022-01-10 23:29:48 +0000 UTC"}}"##
            ),
            "RetrieveWebhookSubscriptionResponse"
        )
        #expect(try Self.roundTrips(Square.RevokeTokenResponse.self, ##"{"success":true}"##), "RevokeTokenResponse")
        #expect(
            try Self.roundTrips(
                Square.SearchAvailabilityResponse.self,
                ##"{"availabilities":[{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T13:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T13:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T14:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T14:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T15:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T15:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-26T16:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T09:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T09:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T10:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T10:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T11:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T11:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T12:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T12:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T13:00:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T13:30:00Z"},{"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMaJcbiRqPIGZuS9"}],"location_id":"LEQHH0YY8B42M","start_at":"2020-11-27T14:00:00Z"}],"errors":[]}"##
            ),
            "SearchAvailabilityResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchCatalogObjectsResponse.self,
                ##"{"objects":[{"id":"X5DZ5NWWAQ44CKBLKIFQGOWK","is_deleted":false,"item_data":{"categories":[{"id":"E7CLE5RZZ744BHWVQQEAHI2C","ordinal":0}],"description":"A delicious blend of black tea.","name":"Tea - Black","product_type":"REGULAR","tax_ids":["ZXITPM6RWHZ7GZ7EIP3YKECM"],"variations":[{"id":"5GSZPX6EU7MM75S57OONG3V5","is_deleted":false,"item_variation_data":{"item_id":"X5DZ5NWWAQ44CKBLKIFQGOWK","name":"Regular","ordinal":1,"price_money":{"amount":150,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2017-10-26T15:27:31.626Z","version":1509031651626},{"id":"XVLBN7DU6JTWHJTG5F265B43","is_deleted":false,"item_variation_data":{"item_id":"X5DZ5NWWAQ44CKBLKIFQGOWK","name":"Large","ordinal":2,"price_money":{"amount":225,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2017-10-26T15:27:31.626Z","version":1509031651626}],"visibility":"PRIVATE"},"present_at_all_locations":true,"type":"ITEM","updated_at":"2017-10-26T15:41:32.337Z","version":1509032492337},{"id":"NNNEM3LA656Q46NXLWCNI7S5","is_deleted":false,"item_data":{"categories":[{"id":"E7CLE5RZZ744BHWVQQEAHI2C","ordinal":0}],"description":"Relaxing green herbal tea.","name":"Tea - Green","product_type":"REGULAR","tax_ids":["ZXITPM6RWHZ7GZ7EIP3YKECM"],"variations":[{"id":"FHYBVIA6NVBCSOVETA62WEA4","is_deleted":false,"item_variation_data":{"item_id":"NNNEM3LA656Q46NXLWCNI7S5","name":"Regular","ordinal":1,"price_money":{"amount":150,"currency":"USD"},"pricing_type":"FIXED_PRICING"},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2017-10-26T15:29:00.524Z","version":1509031740524}],"visibility":"PRIVATE"},"present_at_all_locations":true,"type":"ITEM","updated_at":"2017-10-26T15:41:23.232Z","version":1509032483232}]}"##
            ),
            "SearchCatalogObjectsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchCustomersResponse.self,
                ##"{"cursor":"9dpS093Uy12AzeE","customers":[{"address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2018-01-23T20:21:54.859Z","creation_source":"DIRECTORY","email_address":"james.bond@example.com","family_name":"Bond","given_name":"James","group_ids":["545AXB44B4XXWMVQ4W8SBT3HHF"],"id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","phone_number":"+1-212-555-4250","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID_2","segment_ids":["1KB9JE5EGJXCW.REACHABLE"],"updated_at":"2020-04-20T10:02:43.083Z","version":7},{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2018-01-30T14:10:54.859Z","creation_source":"THIRD_PARTY","email_address":"amelia.earhart@example.com","family_name":"Earhart","given_name":"Amelia","group_ids":["545AXB44B4XXWMVQ4W8SBT3HHF"],"id":"A9641GZW2H7Z56YYSD41Q12HDW","note":"a customer","phone_number":"+1-212-555-9238","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID_1","segment_ids":["1KB9JE5EGJXCW.REACHABLE"],"updated_at":"2018-03-08T18:25:21.342Z","version":1}]}"##
            ),
            "SearchCustomersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchEventsResponse.self,
                ##"{"cursor":"6b571fc9773647f=","events":[{"created_at":"2022-04-26T10:08:40.454726","data":{"id":"ORSEVtZAJxb37RA1EiGw","object":{"dispute":{"amount_money":{"amount":8801,"currency":"USD"},"brand_dispute_id":"r9rKGSBBQbywBNnWWIiGFg","card_brand":"VISA","created_at":"2020-02-19T21:24:53.258Z","disputed_payment":{"payment_id":"fbmsaEOpoARDKxiSGH1fqPuqoqFZY"},"due_at":"2020-03-04T00:00:00.000Z","id":"ORSEVtZAJxb37RA1EiGw","location_id":"VJDQQP3CG14EY","reason":"AMOUNT_DIFFERS","reported_at":"2020-02-19T00:00:00.000Z","state":"WON","updated_at":"2020-02-19T21:34:41.851Z","version":6}},"type":"dispute"},"event_id":"73ecd468-0aba-424f-b862-583d44efe7c8","location_id":"VJDQQP3CG14EY","merchant_id":"0HPGX5JYE6EE1","type":"dispute.state.updated"}],"metadata":[{"api_version":"2022-12-13","event_id":"73ecd468-0aba-424f-b862-583d44efe7c8"}]}"##
            ),
            "SearchEventsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchInvoicesResponse.self,
                ##"{"cursor":"ChoIDhIWVm54ZVRhLXhySFBOejBBM2xJb2daUQoFCI4IGAE","invoices":[{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"created_at":"2020-06-18T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","reminders":[{"message":"Your invoice is due tomorrow","relative_scheduled_days":-1,"status":"PENDING","uid":"beebd363-e47f-4075-8785-c235aaa7df11"}],"request_type":"BALANCE","tipping_enabled":true,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"DRAFT","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2020-06-18T17:45:13Z","version":0},{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":true},"created_at":"2021-01-23T15:29:12Z","delivery_method":"EMAIL","id":"inv:0-ChC366qAfskpGrBI_1bozs9mEA3","invoice_number":"inv-455","location_id":"ES0RJRZYEC39A","next_payment_amount_money":{"amount":3000,"currency":"USD"},"order_id":"a65jnS8NXbfprvGJzY9F4fQTuaB","payment_requests":[{"automatic_payment_source":"CARD_ON_FILE","card_id":"ccof:IkWfpLj4tNHMyFii3GB","computed_amount_money":{"amount":1000,"currency":"USD"},"due_date":"2021-01-23","percentage_requested":"25","request_type":"DEPOSIT","tipping_enabled":false,"total_completed_amount_money":{"amount":1000,"currency":"USD"},"uid":"66c3bdfd-5090-4ff9-a8a0-c1e1a2ffa176"},{"automatic_payment_source":"CARD_ON_FILE","card_id":"ccof:IkWfpLj4tNHMyFii3GB","computed_amount_money":{"amount":3000,"currency":"USD"},"due_date":"2021-06-15","request_type":"BALANCE","tipping_enabled":false,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"120c5e18-4f80-4f6b-b159-774cb9bf8f99"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"public_url":"https://squareup.com/pay-invoice/invtmp:5e22a2c2-47c1-46d6-b061-808764dfe2b9","sale_or_service_date":"2030-01-24","status":"PARTIALLY_PAID","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","updated_at":"2021-01-23T15:29:56Z","version":3}]}"##
            ),
            "SearchInvoicesResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchLoyaltyAccountsResponse.self,
                ##"{"loyalty_accounts":[{"balance":10,"created_at":"2020-05-08T21:44:32Z","customer_id":"Q8002FAM9V1EZ0ADB2T5609X6NET1H0","id":"79b807d2-d786-46a9-933b-918028d7a8c5","lifetime_points":20,"mapping":{"created_at":"2020-05-08T21:44:32Z","id":"66aaab3f-da99-49ed-8b19-b87f851c844f","phone_number":"+14155551234"},"program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","updated_at":"2020-05-08T21:44:32Z"}]}"##
            ),
            "SearchLoyaltyAccountsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchLoyaltyEventsResponse.self,
                ##"{"events":[{"accumulate_points":{"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","order_id":"PyATxhYLfsMqpVkcKJITPydgEYfZY","points":5},"created_at":"2020-05-08T22:01:30Z","id":"c27c8465-806e-36f2-b4b3-71f5887b5ba8","location_id":"P034NEENMD09F","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","source":"LOYALTY_API","type":"ACCUMULATE_POINTS"},{"created_at":"2020-05-08T22:01:15Z","id":"e4a5cbc3-a4d0-3779-98e9-e578885d9430","location_id":"P034NEENMD09F","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","redeem_reward":{"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","order_id":"PyATxhYLfsMqpVkcKJITPydgEYfZY","reward_id":"d03f79f4-815f-3500-b851-cc1e68a457f9"},"source":"LOYALTY_API","type":"REDEEM_REWARD"},{"create_reward":{"loyalty_program_id":"d619f755-2d17-41f3-990d-c04ecedd64dd","points":-10,"reward_id":"d03f79f4-815f-3500-b851-cc1e68a457f9"},"created_at":"2020-05-08T22:00:44Z","id":"5e127479-0b03-3671-ab1e-15faea8b7188","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","source":"LOYALTY_API","type":"CREATE_REWARD"}]}"##
            ),
            "SearchLoyaltyEventsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchLoyaltyRewardsResponse.self,
                ##"{"rewards":[{"created_at":"2020-05-08T22:00:44Z","id":"d03f79f4-815f-3500-b851-cc1e68a457f9","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","order_id":"PyATxhYLfsMqpVkcKJITPydgEYfZY","points":10,"redeemed_at":"2020-05-08T22:01:17Z","reward_tier_id":"e1b39225-9da5-43d1-a5db-782cdd8ad94f","status":"REDEEMED","updated_at":"2020-05-08T22:01:17Z"},{"created_at":"2020-05-08T21:55:42Z","id":"9f18ac21-233a-31c3-be77-b45840f5a810","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","points":10,"redeemed_at":"2020-05-08T21:56:00Z","reward_tier_id":"e1b39225-9da5-43d1-a5db-782cdd8ad94f","status":"REDEEMED","updated_at":"2020-05-08T21:56:00Z"},{"created_at":"2020-05-01T21:49:54Z","id":"a8f43ebe-2ad6-3001-bdd5-7d7c2da08943","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","order_id":"5NB69ZNh3FbsOs1ox43bh1xrli6YY","points":10,"reward_tier_id":"e1b39225-9da5-43d1-a5db-782cdd8ad94f","status":"DELETED","updated_at":"2020-05-08T21:55:10Z"},{"created_at":"2020-05-01T20:20:37Z","id":"a051254c-f840-3b45-8cf1-50bcd38ff92a","loyalty_account_id":"5adcb100-07f1-4ee7-b8c6-6bb9ebc474bd","order_id":"LQQ16znvi2VIUKPVhUfJefzr1eEZY","points":10,"reward_tier_id":"e1b39225-9da5-43d1-a5db-782cdd8ad94f","status":"ISSUED","updated_at":"2020-05-01T20:20:40Z"}]}"##
            ),
            "SearchLoyaltyRewardsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchOrdersResponse.self,
                ##"{"cursor":"123","order_entries":[{"location_id":"057P5VYJ4A5X1","order_id":"CAISEM82RcpmcFBM0TfOyiHV3es","version":1},{"location_id":"18YC4JDH91E1H","order_id":"CAISENgvlJ6jLWAzERDzjyHVybY"},{"location_id":"057P5VYJ4A5X1","order_id":"CAISEM52YcpmcWAzERDOyiWS3ty"}]}"##
            ),
            "SearchOrdersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchScheduledShiftsResponse.self,
                ##"{"cursor":"xoxp-123-2123-123232","scheduled_shifts":[{"created_at":"2019-02-25T03:11:00-05:00","draft_shift_details":{"end_at":"2019-01-25T13:11:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Dont forget to prep the vegetables","start_at":"2019-01-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"id":"K0YH4CV5462JB","updated_at":"2019-02-25T03:11:00-05:00","version":1}]}"##
            ),
            "SearchScheduledShiftsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchShiftsResponse.self,
                ##"{"shifts":[{"breaks":[{"break_type_id":"REGS1EQR1TPZ5","end_at":"2019-01-21T06:11:00-05:00","expected_duration":"PT10M","id":"SJW7X6AKEJQ65","is_paid":true,"name":"Tea Break","start_at":"2019-01-21T06:11:00-05:00"}],"created_at":"2019-01-24T01:12:03Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"employee_id":"ormj0jJJZ5OZIzxrZYJI","end_at":"2019-01-21T13:11:00-05:00","id":"X714F3HA6D1PT","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-21T03:11:00-05:00","status":"CLOSED","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York","updated_at":"2019-02-07T22:21:08Z","version":6,"wage":{"hourly_rate":{"amount":1100,"currency":"USD"},"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","tip_eligible":true,"title":"Barista"}},{"breaks":[{"break_type_id":"WQX00VR99F53J","end_at":"2019-01-23T14:40:00-05:00","expected_duration":"PT10M","id":"BKS6VR7WR748A","is_paid":true,"name":"Tea Break","start_at":"2019-01-23T14:30:00-05:00"},{"break_type_id":"P6Q468ZFRN1AC","end_at":"2019-01-22T12:44:00-05:00","expected_duration":"PT15M","id":"BQFEZSHFZSC51","is_paid":false,"name":"Coffee Break","start_at":"2019-01-22T12:30:00-05:00"}],"created_at":"2019-01-23T23:32:45Z","declared_cash_tip_money":{"amount":0,"currency":"USD"},"employee_id":"33fJchumvVdJwxV0H6L9","end_at":"2019-01-22T13:02:00-05:00","id":"GDHYBZYWK0P2V","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-22T12:02:00-05:00","status":"CLOSED","team_member_id":"33fJchumvVdJwxV0H6L9","timezone":"America/New_York","updated_at":"2019-01-24T00:56:25Z","version":16,"wage":{"hourly_rate":{"amount":1600,"currency":"USD"},"job_id":"gcbz15vKGnMKmaWJJ152kjim","tip_eligible":true,"title":"Cook"}}]}"##
            ),
            "SearchShiftsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchSubscriptionsResponse.self,
                ##"{"subscriptions":[{"canceled_date":"2021-10-30","card_id":"ccof:mueUsvgajChmjEbp4GB","charged_through_date":"2021-11-20","created_at":"2021-10-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"de86fc96-8664-474b-af1a-abbe59cacf0e","location_id":"S8GWD5R9QB376","paid_until_date":"2021-11-20","plan_variation_id":"L3TJVDHVBEQEGQDEZL2JJM7R","source":{"name":"My Application"},"start_date":"2021-10-20","status":"CANCELED","timezone":"UTC"},{"charged_through_date":"2022-08-19","created_at":"2022-01-19T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"56214fb2-cc85-47a1-93bc-44f3766bb56f","invoice_ids":["grebK0Q_l8H4fqoMMVvt-Q","rcX_i3sNmHTGKhI4W2mceA"],"location_id":"S8GWD5R9QB376","plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","price_override_money":{"amount":1000,"currency":"USD"},"source":{"name":"My Application"},"start_date":"2022-01-19","status":"PAUSED","tax_percentage":"5","timezone":"America/Los_Angeles","version":2},{"card_id":"ccof:qy5x8hHGYsgLrp4Q4GB","created_at":"2023-06-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"56214fb2-cc85-47a1-93bc-44f3766bb56f","location_id":"S8GWD5R9QB376","phases":[{"order_template_id":"U2NaowWxzXwpsZU697x7ZHOAnCNZY","ordinal":0,"plan_phase_uid":"X2Q2AONPB3RB64Y27S25QCZP","uid":"873451e0-745b-4e87-ab0b-c574933fe616"}],"plan_variation_id":"6JHXF3B2CW3YKHDV4XEM674H","source":{"name":"My Application"},"start_date":"2023-06-20","status":"ACTIVE","timezone":"America/Los_Angeles","version":1}]}"##
            ),
            "SearchSubscriptionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchTeamMembersResponse.self,
                ##"{"cursor":"N:9UglUjOXQ13-hMFypCft","team_members":[{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2019-07-10T17:26:48Z","email_address":"johnny_cash@squareup.com","family_name":"Cash","given_name":"Johnny","id":"-3oZQKPKVk6gUXU_V5Qa","is_owner":false,"reference_id":"12345678","status":"ACTIVE","updated_at":"2020-04-28T21:49:28Z","wage_setting":{"created_at":"2021-06-11T22:55:45Z","is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"hourly_rate":{"amount":1443,"currency":"USD"},"job_id":"FjS8x95cqHiMenw4f1NAUH4P","job_title":"Manager","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":2000,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"-3oZQKPKVk6gUXU_V5Qa","updated_at":"2021-06-11T22:55:45Z","version":1}},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T18:14:01Z","family_name":"Smith","given_name":"Lombard","id":"1AVJj0DjkzbmbJw5r4KK","is_owner":false,"phone_number":"+14155552671","reference_id":"abcded","status":"ACTIVE","updated_at":"2020-06-09T17:38:05Z","wage_setting":{"created_at":"2020-03-24T18:14:01Z","is_overtime_exempt":true,"job_assignments":[{"hourly_rate":{"amount":2400,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"1AVJj0DjkzbmbJw5r4KK","updated_at":"2020-06-09T17:38:05Z","version":2}},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T01:09:25Z","family_name":"Sway","given_name":"Monica","id":"2JCmiJol_KKFs9z2Evim","is_owner":false,"status":"ACTIVE","updated_at":"2020-03-24T01:11:25Z","wage_setting":{"created_at":"2020-03-24T01:09:25Z","is_overtime_exempt":true,"job_assignments":[{"hourly_rate":{"amount":2400,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"2JCmiJol_KKFs9z2Evim","updated_at":"2020-03-24T01:09:25Z","version":1}},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T01:09:23Z","family_name":"Ipsum","given_name":"Elton","id":"4uXcJQSLtbk3F0UQHFNQ","is_owner":false,"status":"ACTIVE","updated_at":"2020-03-24T01:15:23Z"},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T01:09:23Z","family_name":"Lo","given_name":"Steven","id":"5CoUpyrw1YwGWcRd-eDL","is_owner":false,"status":"ACTIVE","updated_at":"2020-03-24T01:19:23Z"},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T18:14:03Z","family_name":"Steward","given_name":"Patrick","id":"5MRPTTp8MMBLVSmzrGha","is_owner":false,"phone_number":"+14155552671","status":"ACTIVE","updated_at":"2020-03-24T18:18:03Z","wage_setting":{"created_at":"2020-03-24T18:14:03Z","is_overtime_exempt":true,"job_assignments":[{"hourly_rate":{"amount":2000,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"5MRPTTp8MMBLVSmzrGha","updated_at":"2020-03-24T18:14:03Z","version":1}},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T01:09:25Z","family_name":"Manny","given_name":"Ivy","id":"7F5ZxsfRnkexhu1PTbfh","is_owner":false,"status":"ACTIVE","updated_at":"2020-03-24T01:09:25Z"},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T18:14:02Z","email_address":"john_smith@example.com","family_name":"Smith","given_name":"John","id":"808X9HR72yKvVaigQXf4","is_owner":false,"phone_number":"+14155552671","status":"ACTIVE","updated_at":"2020-03-24T18:14:02Z"},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T18:14:00Z","email_address":"r_wen@example.com","family_name":"Wen","given_name":"Robert","id":"9MVDVoY4hazkWKGo_OuZ","is_owner":false,"phone_number":"+14155552671","status":"ACTIVE","updated_at":"2020-03-24T18:14:00Z"},{"assigned_locations":{"assignment_type":"ALL_CURRENT_AND_FUTURE_LOCATIONS"},"created_at":"2020-03-24T18:14:00Z","email_address":"asimpson@example.com","family_name":"Simpson","given_name":"Ashley","id":"9UglUjOXQ13-hMFypCft","is_owner":false,"phone_number":"+14155552671","status":"ACTIVE","updated_at":"2020-03-24T18:18:00Z","wage_setting":{"created_at":"2020-03-24T18:14:00Z","is_overtime_exempt":true,"job_assignments":[{"hourly_rate":{"amount":2000,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"9UglUjOXQ13-hMFypCft","updated_at":"2020-03-24T18:14:03Z","version":1}}]}"##
            ),
            "SearchTeamMembersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchTerminalActionsResponse.self,
                ##"{"action":[{"app_id":"APP_ID","created_at":"2022-04-08T15:14:04.895Z","deadline_duration":"PT5M","device_id":"DEVICE_ID","id":"termapia:oBGWlAats8xWCiCE","location_id":"LOCATION_ID","save_card_options":{"customer_id":"CUSTOMER_ID","reference_id":"user-id-1"},"status":"IN_PROGRESS","type":"SAVE_CARD","updated_at":"2022-04-08T15:14:05.446Z"},{"app_id":"APP_ID","created_at":"2022-04-08T15:14:01.210Z","deadline_duration":"PT5M","device_id":"DEVICE_ID","id":"termapia:K2NY2YSSml3lTiCE","location_id":"LOCATION_ID","save_card_options":{"card_id":"ccof:CARD_ID","customer_id":"CUSTOMER_ID","reference_id":"user-id-1"},"status":"COMPLETED","type":"SAVE_CARD","updated_at":"2022-04-08T15:14:09.861Z"}],"cursor":"CURSOR"}"##
            ),
            "SearchTerminalActionsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchTerminalCheckoutsResponse.self,
                ##"{"checkouts":[{"amount_money":{"amount":2610,"currency":"USD"},"app_id":"APP_ID","created_at":"2020-03-31T18:13:15.921Z","deadline_duration":"PT5M","device_options":{"device_id":"dbb5d83a-7838-11ea-bc55-0242ac130003","skip_receipt_screen":false,"tip_settings":{"allow_tipping":false}},"id":"tsQPvzwBpMqqO","note":"A brief note","payment_ids":["rXnhZzywrEk4vR6pw76fPZfgvaB"],"reference_id":"id14467","status":"COMPLETED","updated_at":"2020-03-31T18:13:52.725Z"},{"amount_money":{"amount":2610,"currency":"USD"},"app_id":"APP_ID","created_at":"2020-03-31T18:08:31.882Z","deadline_duration":"PT5M","device_options":{"device_id":"dbb5d83a-7838-11ea-bc55-0242ac130003","skip_receipt_screen":true,"tip_settings":{"allow_tipping":false}},"id":"XlOPTgcEhrbqO","note":"A brief note","payment_ids":["VYBF861PaoKPP7Pih0TlbZiNvaB"],"reference_id":"id41623","status":"COMPLETED","updated_at":"2020-03-31T18:08:41.635Z"}],"cursor":"RiTJqBoTuXlbLmmrPvEkX9iG7XnQ4W4RjGnH"}"##
            ),
            "SearchTerminalCheckoutsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchTerminalRefundsResponse.self,
                ##"{"refunds":[{"amount_money":{"amount":111,"currency":"CAD"},"app_id":"sandbox-sq0idb-c2OuYt13YaCAeJq_2cd8OQ","card":{"bin":"411111","card_brand":"INTERAC","card_type":"CREDIT","exp_month":1,"exp_year":2022,"fingerprint":"sq-1-B1fP9MNNmZgVVaPKRND6oDKYbz25S2cTvg9Mzwg3RMTK1zT1PiGRT-AE3nTA8vSmmw","last_4":"1111"},"created_at":"2020-09-29T15:21:46.771Z","deadline_duration":"PT5M","device_id":"f72dfb8e-4d65-4e56-aade-ec3fb8d33291","id":"009DP5HD-5O5OvgkcNUhl7JBuINflcjKqUzXZY","location_id":"76C9W6K8CNNQ5","order_id":"kcuKDKreRaI4gF4TjmEgZjHk8Z7YY","payment_id":"5O5OvgkcNUhl7JBuINflcjKqUzXZY","reason":"Returning item","refund_id":"5O5OvgkcNUhl7JBuINflcjKqUzXZY_43Q4iGp7sNeATiWrUruA1EYeMRUXaddXXlDDJ1EQLvb","status":"COMPLETED","updated_at":"2020-09-29T15:21:48.675Z"}]}"##
            ),
            "SearchTerminalRefundsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchTimecardsResponse.self,
                ##"{"timecards":[{"breaks":[{"break_type_id":"REGS1EQR1TPZ5","end_at":"2019-01-21T06:11:00-05:00","expected_duration":"PT10M","id":"SJW7X6AKEJQ65","is_paid":true,"name":"Tea Break","start_at":"2019-01-21T06:11:00-05:00"}],"created_at":"2019-01-24T01:12:03Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"end_at":"2019-01-21T13:11:00-05:00","id":"X714F3HA6D1PT","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-21T03:11:00-05:00","status":"CLOSED","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York","updated_at":"2019-02-07T22:21:08Z","version":6,"wage":{"hourly_rate":{"amount":1100,"currency":"USD"},"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","tip_eligible":true,"title":"Barista"}},{"breaks":[{"break_type_id":"WQX00VR99F53J","end_at":"2019-01-22T14:40:00-05:00","expected_duration":"PT10M","id":"BKS6VR7WR748A","is_paid":true,"name":"Tea Break","start_at":"2019-01-22T14:30:00-05:00"},{"break_type_id":"P6Q468ZFRN1AC","end_at":"2019-01-22T12:44:00-05:00","expected_duration":"PT15M","id":"BQFEZSHFZSC51","is_paid":false,"name":"Coffee Break","start_at":"2019-01-22T12:30:00-05:00"}],"created_at":"2019-01-23T23:32:45Z","declared_cash_tip_money":{"amount":0,"currency":"USD"},"end_at":"2019-01-22T13:02:00-05:00","id":"GDHYBZYWK0P2V","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-22T12:02:00-05:00","status":"CLOSED","team_member_id":"33fJchumvVdJwxV0H6L9","timezone":"America/New_York","updated_at":"2019-01-24T00:56:25Z","version":16,"wage":{"hourly_rate":{"amount":1600,"currency":"USD"},"job_id":"gcbz15vKGnMKmaWJJ152kjim","tip_eligible":true,"title":"Cook"}}]}"##
            ),
            "SearchTimecardsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchTransferOrdersResponse.self,
                ##"{"cursor":"eyJsYXN0X3VwZGF0ZWRfYXQiOjE3NTMxMTU1NDBfMTIzfQ==","transfer_orders":[{"created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-09T05:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"5","quantity_pending":"5","quantity_received":"0","uid":"1"}],"notes":"Inventory rebalance between stores","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"STARTED","tracking_number":"TRACK123456789","updated_at":"2025-01-15T10:32:00Z","version":1753118664873},{"created_at":"2025-01-14T14:20:00Z","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-08T12:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_456","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_002","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"10","quantity_pending":"3","quantity_received":"7","uid":"1"}],"notes":"Seasonal stock transfer","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"PARTIALLY_RECEIVED","updated_at":"2025-01-15T09:45:00Z","version":1753115540123}]}"##
            ),
            "SearchTransferOrdersResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SearchVendorsResponse.self,
                ##"{"vendors":[{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Joe's Fresh Seafood","note":"a vendor","status":"ACTIVE","updated_at":"2022-03-16T10:21:54.859Z","version":1}]}"##
            ),
            "SearchVendorsResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 276 to 300 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.StartTransferOrderResponse.self,
                ##"{"transfer_order":{"created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_456","expected_at":"2025-11-09T05:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"5","quantity_pending":"5","quantity_received":"0","uid":"1"},{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_002","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"3","quantity_pending":"3","quantity_received":"0","uid":"2"}],"notes":"Example transfer order for inventory redistribution between locations","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_123","status":"STARTED","tracking_number":"TRACK123456789","updated_at":"2025-01-15T10:32:00Z","version":1753118664873}}"##
            ),
            "StartTransferOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SubmitEvidenceResponse.self,
                ##"{"dispute":{"amount_money":{"amount":4350,"currency":"USD"},"brand_dispute_id":"100000399240","card_brand":"VISA","created_at":"2022-05-18T16:02:15.313Z","disputed_payment":{"payment_id":"2yeBUWJzllJTpmnSqtMRAL19taB"},"due_at":"2022-06-01T00:00:00.000Z","id":"EAZoK70gX3fyvibecLwIGB","location_id":"LSY8XKGSMMX94","reason":"CUSTOMER_REQUESTS_CREDIT","reported_at":"2022-05-18T00:00:00.000Z","state":"PROCESSING","updated_at":"2022-05-18T16:02:15.313Z","version":4}}"##
            ),
            "SubmitEvidenceResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.SwapPlanResponse.self,
                ##"{"actions":[{"effective_date":"2023-11-17","id":"f0a1dfdc-675b-3a14-a640-99f7ac1cee83","new_plan_variation_id":"FQ7CDXXWSLUJRPM3GFJSJGZ7","phases":[{"order_template_id":"uhhnjH9osVv3shUADwaC0b3hNxQZY","ordinal":0}],"type":"SWAP_PLAN"}],"subscription":{"created_at":"2023-06-20T21:53:10Z","customer_id":"CHFGVKYY8RSV93M5KCYTG4PN0G","id":"9ba40961-995a-4a3d-8c53-048c40cafc13","location_id":"S8GWD5R9QB376","phases":[{"order_template_id":"E6oBY5WfQ2eN4pkYZwq4ka6n7KeZY","ordinal":0,"plan_phase_uid":"C66BKH3ASTDYGJJCEZXQQSS7","uid":"98d6f53b-40e1-4714-8827-032fd923be25"}],"plan_variation_id":"FQ7CDXXWSLUJRPM3GFJSJGZ7","price_override_money":{"amount":2000,"currency":"USD"},"source":{"name":"My Application"},"status":"ACTIVE","timezone":"America/Los_Angeles","version":3}}"##
            ),
            "SwapPlanResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.TestWebhookSubscriptionResponse.self,
                ##"{"subscription_test_result":{"created_at":"2022-01-11 00:06:48.322945116 +0000 UTC m=+3863.054453746","id":"23eed5a9-2b12-403e-b212-7e2889aea0f6","payload":"{\"merchant_id\":\"1ZYMKZY1YFGBW\",\"type\":\"payment.created\",\"event_id\":\"23eed5a9-2b12-403e-b212-7e2889aea0f6\",\"created_at\":\"2022-01-11T00:06:48.322945116Z\",\"data\":{\"type\":\"payment\",\"id\":\"KkAkhdMsgzn59SM8A89WgKwekxLZY\",\"object\":{\"payment\":{\"amount_money\":{\"amount\":100,\"currency\":\"USD\"},\"approved_money\":{\"amount\":100,\"currency\":\"USD\"},\"capabilities\":[\"EDIT_TIP_AMOUNT\",\"EDIT_TIP_AMOUNT_UP\",\"EDIT_TIP_AMOUNT_DOWN\"],\"card_details\":{\"avs_status\":\"AVS_ACCEPTED\",\"card\":{\"bin\":\"540988\",\"card_brand\":\"MASTERCARD\",\"card_type\":\"CREDIT\",\"exp_month\":11,\"exp_year\":2022,\"fingerprint\":\"sq-1-Tvruf3vPQxlvI6n0IcKYfBukrcv6IqWr8UyBdViWXU2yzGn5VMJvrsHMKpINMhPmVg\",\"last_4\":\"9029\",\"prepaid_type\":\"NOT_PREPAID\"},\"card_payment_timeline\":{\"authorized_at\":\"2020-11-22T21:16:51.198Z\"},\"cvv_status\":\"CVV_ACCEPTED\",\"entry_method\":\"KEYED\",\"statement_description\":\"SQ *DEFAULT TEST ACCOUNT\",\"status\":\"AUTHORIZED\"},\"created_at\":\"2020-11-22T21:16:51.086Z\",\"delay_action\":\"CANCEL\",\"delay_duration\":\"PT168H\",\"delayed_until\":\"2020-11-29T21:16:51.086Z\",\"id\":\"hYy9pRFVxpDsO1FB05SunFWUe9JZY\",\"location_id\":\"S8GWD5R9QB376\",\"order_id\":\"03O3USaPaAaFnI6kkwB1JxGgBsUZY\",\"receipt_number\":\"hYy9\",\"risk_evaluation\":{\"created_at\":\"2020-11-22T21:16:51.198Z\",\"risk_level\":\"NORMAL\"},\"source_type\":\"CARD\",\"status\":\"APPROVED\",\"total_money\":{\"amount\":100,\"currency\":\"USD\"},\"updated_at\":\"2020-11-22T21:16:51.198Z\",\"version_token\":\"FfQhQJf9r3VSQIgyWBk1oqhIwiznLwVwJbVVA0bdyEv6o\"}}}}","status_code":404,"updated_at":"2022-01-11 00:06:48.322945116 +0000 UTC m=+3863.054453746"}}"##
            ),
            "TestWebhookSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UnlinkCustomerFromGiftCardResponse.self,
                ##"{"gift_card":{"balance_money":{"amount":2500,"currency":"USD"},"created_at":"2021-03-25T05:13:01Z","gan":"7783320005440920","gan_source":"SQUARE","id":"gftc:71ea002277a34f8a945e284b04822edb","state":"ACTIVE","type":"DIGITAL"}}"##
            ),
            "UnlinkCustomerFromGiftCardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateBookingCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-11-16T15:27:30Z","description":"Update the description as desired.","key":"favoriteShampoo","name":"Favorite shampoo","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-11-16T15:39:38Z","version":2,"visibility":"VISIBILITY_READ_ONLY"},"errors":[]}"##
            ),
            "UpdateBookingCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateBookingResponse.self,
                ##"{"booking":{"address":{"address_line_1":"1955 Broadway","address_line_2":"Suite 600","administrative_district_level_1":"CA","locality":"Oakland","postal_code":"94612"},"appointment_segments":[{"duration_minutes":60,"service_variation_id":"RU3PBTZTK7DXZDQFCJHOK2MC","service_variation_version":1599775456731,"team_member_id":"TMXUrsBWWcHTt79t"}],"created_at":"2020-10-28T15:47:41Z","customer_id":"EX2QSVGTZN4K1E5QE1CBFNVQ8M","customer_note":"I would like to sit near the window please","id":"zkras0xv0xwswx","location_id":"LEQHH0YY8B42M","location_type":"CUSTOMER_LOCATION","seller_note":"","start_at":"2020-11-26T13:00:00Z","status":"ACCEPTED","updated_at":"2020-10-28T15:49:25Z","version":2},"errors":[]}"##
            ),
            "UpdateBookingResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateBreakTypeResponse.self,
                ##"{"break_type":{"break_name":"Lunch","created_at":"2018-06-12T20:19:12Z","expected_duration":"PT50M","id":"Q6JSJS6D4DBCH","is_paid":true,"location_id":"26M7H24AZ9N6R","updated_at":"2019-02-26T23:12:59Z","version":2}}"##
            ),
            "UpdateBreakTypeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateCatalogImageResponse.self,
                ##"{"image":{"id":"L52QOQN2SW3M5QTF9JOCQKNB","image_data":{"caption":"A picture of a cup of coffee","name":"Coffee","url":"https://..."},"type":"IMAGE"}}"##
            ),
            "UpdateCatalogImageResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateCustomerCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-04-26T15:27:30Z","description":"Update the description as desired.","key":"favoritemovie","name":"Favorite Movie","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-04-26T15:39:38Z","version":2,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "UpdateCustomerCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateCustomerGroupResponse.self,
                ##"{"group":{"created_at":"2020-04-13T21:54:57.863Z","id":"2TAT3CMH4Q0A9M87XJZED0WMR3","name":"Loyal Customers","updated_at":"2020-04-13T21:54:58Z"}}"##
            ),
            "UpdateCustomerGroupResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateCustomerResponse.self,
                ##"{"customer":{"address":{"address_line_1":"500 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"created_at":"2016-03-23T20:21:54.859Z","creation_source":"THIRD_PARTY","email_address":"New.Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","note":"updated customer note","preferences":{"email_unsubscribed":false},"reference_id":"YOUR_REFERENCE_ID","updated_at":"2016-05-15T20:21:55Z","version":3}}"##
            ),
            "UpdateCustomerResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateInventoryAdjustmentReasonResponse.self,
                ##"{"adjustment_reason":{"created_at":"2026-07-15T18:24:31.000Z","direction":"DECREASE","id":{"custom_reason_id":"R5BX3PDCZ6EXAMPLE","type":"CUSTOM"},"is_deleted":false,"name":"Charitable donation","updated_at":"2026-07-15T19:02:07.000Z"},"errors":[]}"##
            ),
            "UpdateInventoryAdjustmentReasonResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateInventoryAdjustmentResponse.self,
                ##"{"adjustment":{"catalog_object_id":"W62UWFY35CWMYGVWK6TWJDNI","catalog_object_type":"ITEM_VARIATION","created_at":"2016-11-17T13:02:15.142Z","from_state":"IN_STOCK","id":"UDMOEO78BG6GYWA2XDRYX3KB","location_id":"C6W5YS5QM06F5","occurred_at":"2016-11-16T25:44:22.837Z","quantity":"7.5","reference_id":"4a366069-4096-47a2-99a5-0084ac879509","source":{"application_id":"416ff29c-86c4-4feb-b58c-9705f21f3ea0","name":"Square Point of Sale 4.37","product":"SQUARE_POS"},"team_member_id":"LRK57NSQ5X7PUD05","to_state":"SOLD","total_price_money":{"amount":4550,"currency":"USD"}},"errors":[]}"##
            ),
            "UpdateInventoryAdjustmentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateInvoiceResponse.self,
                ##"{"invoice":{"accepted_payment_methods":{"bank_account":false,"buy_now_pay_later":false,"card":true,"cash_app_pay":false,"square_gift_card":false},"created_at":"2020-06-18T17:45:13Z","custom_fields":[{"label":"Event Reference Number","placement":"ABOVE_LINE_ITEMS","value":"Ref. #1234"},{"label":"Terms of Service","placement":"BELOW_LINE_ITEMS","value":"The terms of service are..."}],"delivery_method":"EMAIL","description":"We appreciate your business!","id":"inv:0-ChCHu2mZEabLeeHahQnXDjZQECY","invoice_number":"inv-100","location_id":"ES0RJRZYEC39A","next_payment_amount_money":{"amount":10000,"currency":"USD"},"order_id":"CAISENgvlJ6jLWAzERDzjyHVybY","payment_requests":[{"automatic_payment_source":"NONE","computed_amount_money":{"amount":10000,"currency":"USD"},"due_date":"2030-01-24","request_type":"BALANCE","tipping_enabled":false,"total_completed_amount_money":{"amount":0,"currency":"USD"},"uid":"2da7964f-f3d2-4f43-81e8-5aa220bf3355"}],"primary_recipient":{"customer_id":"JDKYHBWT1D4F8MFH63DBMEN8Y4","email_address":"Amelia.Earhart@example.com","family_name":"Earhart","given_name":"Amelia","phone_number":"1-212-555-4240"},"sale_or_service_date":"2030-01-24","scheduled_at":"2030-01-13T10:00:00Z","status":"UNPAID","store_payment_method_enabled":false,"timezone":"America/Los_Angeles","title":"Event Planning Services","updated_at":"2020-06-18T18:23:11Z","version":2}}"##
            ),
            "UpdateInvoiceResponse"
        )
        #expect(try Self.roundTrips(Square.UpdateItemModifierListsResponse.self, ##"{"updated_at":"2016-11-16T22:25:24.878Z"}"##), "UpdateItemModifierListsResponse")
        #expect(try Self.roundTrips(Square.UpdateItemTaxesResponse.self, ##"{"updated_at":"2016-11-16T22:25:24.878Z"}"##), "UpdateItemTaxesResponse")
        #expect(
            try Self.roundTrips(
                Square.UpdateJobResponse.self,
                ##"{"job":{"created_at":"2021-06-11T22:55:45Z","id":"1yJlHapkseYnNPETIU1B","is_tip_eligible":true,"title":"Cashier 1","updated_at":"2021-06-13T12:55:45Z","version":2}}"##
            ),
            "UpdateJobResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateLocationCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-12-02T19:06:36.559Z","description":"Update the description as desired.","key":"bestseller","name":"Bestseller","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2022-12-02T19:34:10.181Z","version":2,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "UpdateLocationCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateLocationResponse.self,
                ##"{"location":{"address":{"address_line_1":"1234 Peachtree St. NE","administrative_district_level_1":"GA","locality":"Atlanta","postal_code":"30309"},"business_hours":{"periods":[{"day_of_week":"FRI","end_local_time":"18:00","start_local_time":"07:00"},{"day_of_week":"SAT","end_local_time":"18:00","start_local_time":"07:00"},{"day_of_week":"SUN","end_local_time":"15:00","start_local_time":"09:00"}]},"business_name":"Jet Fuel Coffee","capabilities":["CREDIT_CARD_PROCESSING"],"coordinates":{"latitude":33.7889,"longitude":-84.3841},"country":"US","created_at":"2022-02-19T17:58:25Z","currency":"USD","description":"Midtown Atlanta store - Open weekends","id":"3Z4V4WHQK64X9","language_code":"en-US","mcc":"7299","merchant_id":"3MYCJG5GVYQ8Q","name":"Midtown","status":"ACTIVE","timezone":"America/New_York","type":"PHYSICAL"}}"##
            ),
            "UpdateLocationResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateLocationSettingsResponse.self,
                ##"{"location_settings":{"branding":{"button_color":"#00b23b","button_shape":"ROUNDED","header_type":"FRAMED_LOGO"},"customer_notes_enabled":false,"location_id":"LOCATION_ID_1","policies":[{"description":"This is my Return Policy","title":"Return Policy","uid":"POLICY_ID_1"},{"description":"Items may be returned within 30 days of purchase.","title":"Return Policy","uid":"POLICY_ID_2"}],"tipping":{"default_percent":20,"default_whole_amount_money":{"amount":100,"currency":"USD"},"percentages":[15,20,25],"smart_tipping_enabled":true,"whole_amounts":[{"amount":1000,"currency":"USD"},{"amount":1500,"currency":"USD"},{"amount":2000,"currency":"USD"}]},"updated_at":"2022-06-16T22:25:35Z"}}"##
            ),
            "UpdateLocationSettingsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateMerchantCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2023-05-05T19:06:36.559Z","description":"Update the description as desired.","key":"alternative_seller_name","name":"Alternative Merchant Name","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.String"},"updated_at":"2023-05-05T19:34:10.181Z","version":2,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "UpdateMerchantCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateMerchantSettingsResponse.self,
                ##"{"merchant_settings":{"merchant_id":"MERCHANT_ID","payment_methods":{"afterpay_clearpay":{"enabled":true,"item_eligibility_range":{"max":{"amount":10000,"currency":"USD"},"min":{"amount":100,"currency":"USD"}},"order_eligibility_range":{"max":{"amount":10000,"currency":"USD"},"min":{"amount":100,"currency":"USD"}}},"apple_pay":{"enabled":false},"cash_app_pay":{"enabled":true},"google_pay":{"enabled":true}},"updated_at":"2022-06-16T22:25:35Z"}}"##
            ),
            "UpdateMerchantSettingsResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateOrderCustomAttributeDefinitionResponse.self,
                ##"{"custom_attribute_definition":{"created_at":"2022-11-16T16:53:23.141Z","description":"The number of people seated at a table","key":"cover-count","name":"Cover count","schema":{"$ref":"https://developer-production-s.squarecdn.com/schemas/v1/common.json#squareup.common.Number"},"updated_at":"2022-11-16T17:44:11.436Z","version":2,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "UpdateOrderCustomAttributeDefinitionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateOrderResponse.self,
                ##"{"order":{"created_at":"2019-08-23T18:26:18.243Z","id":"DREk7wJcyXNHqULq8JJ2iPAsluJZY","line_items":[{"base_price_money":{"amount":500,"currency":"USD"},"gross_sales_money":{"amount":500,"currency":"USD"},"name":"Small Coffee","quantity":"1","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":500,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"EuYkakhmu3ksHIds5Hiot","variation_total_price_money":{"amount":500,"currency":"USD"}},{"base_price_money":{"amount":200,"currency":"USD"},"gross_sales_money":{"amount":400,"currency":"USD"},"name":"COOKIE","quantity":"2","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":400,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"uid":"cookie_uid","variation_total_price_money":{"amount":400,"currency":"USD"}}],"location_id":"MXVQSVNDGN3C8","net_amounts":{"discount_money":{"amount":0,"currency":"USD"},"service_charge_money":{"amount":0,"currency":"USD"},"tax_money":{"amount":0,"currency":"USD"},"total_money":{"amount":900,"currency":"USD"}},"source":{"name":"Cookies"},"state":"OPEN","total_discount_money":{"amount":0,"currency":"USD"},"total_money":{"amount":900,"currency":"USD"},"total_service_charge_money":{"amount":0,"currency":"USD"},"total_tax_money":{"amount":0,"currency":"USD"},"updated_at":"2019-08-23T18:33:47.523Z","version":2}}"##
            ),
            "UpdateOrderResponse"
        )
    }
}

extension `Square.Example Tests` {
    @Test
    func `the description's examples 301 to 322 are read and written`() throws {
        #expect(
            try Self.roundTrips(
                Square.UpdatePaymentLinkResponse.self,
                ##"{"payment_link":{"checkout_options":{"ask_for_shipping_address":true},"created_at":"2022-04-26T00:15:15Z","id":"TY4BWEDJ6AI5MBIV","long_url":"https://checkout.square.site/EXAMPLE","order_id":"Qqc8ypQGvxVwc46Cch4zHTaJqc4F","payment_note":"test","updated_at":"2022-04-26T00:18:24Z","url":"https://square.link/u/EXAMPLE","version":2}}"##
            ),
            "UpdatePaymentLinkResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdatePaymentResponse.self,
                ##"{"payment":{"amount_money":{"amount":1000,"currency":"USD"},"application_details":{"application_id":"sq0ids-TcgftTEtKxJTRF1lCFJ9TA","square_product":"ECOMMERCE_API"},"approved_money":{"amount":1000,"currency":"USD"},"capabilities":["EDIT_AMOUNT_UP","EDIT_AMOUNT_DOWN","EDIT_TIP_AMOUNT_UP","EDIT_TIP_AMOUNT_DOWN"],"card_details":{"auth_result_code":"68aLBM","avs_status":"AVS_ACCEPTED","card":{"bin":"411111","card_brand":"VISA","card_type":"DEBIT","exp_month":11,"exp_year":2022,"fingerprint":"sq-1-Hxim77tbdcbGejOejnoAklBVJed2YFLTmirfl8Q5XZzObTc8qY_U8RkwzoNL8dCEcQ","last_4":"1111","prepaid_type":"NOT_PREPAID"},"card_payment_timeline":{"authorized_at":"2021-10-13T20:26:44.364Z"},"cvv_status":"CVV_ACCEPTED","entry_method":"ON_FILE","statement_description":"SQ *EXAMPLE TEST GOSQ.C","status":"AUTHORIZED"},"created_at":"2021-10-13T20:26:44.191Z","customer_id":"W92WH6P11H4Z77CTET0RNTGFW8","delay_action":"CANCEL","delay_duration":"PT168H","delayed_until":"2021-10-20T20:26:44.191Z","id":"1QjqpBVyrI9S4H9sTGDWU9JeiWdZY","location_id":"L88917AVBK2S5","note":"Example Note","order_id":"nUSN9TdxpiK3SrQg3wzmf6r8LP9YY","receipt_number":"1Qjq","risk_evaluation":{"created_at":"2021-10-13T20:26:45.271Z","risk_level":"NORMAL"},"source_type":"CARD","status":"APPROVED","tip_money":{"amount":100,"currency":"USD"},"total_money":{"amount":1100,"currency":"USD"},"updated_at":"2021-10-13T20:26:44.364Z","version_token":"rDrXnqiS7fJgexccgdpzmwqTiXui1aIKCp9EchZ7trE6o"}}"##
            ),
            "UpdatePaymentResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateScheduledShiftResponse.self,
                ##"{"scheduled_shift":{"created_at":"2019-02-25T03:11:00-05:00","draft_shift_details":{"end_at":"2019-03-25T13:18:00-05:00","is_deleted":false,"job_id":"FzbJAtt9qEWncK1BWgVCxQ6M","location_id":"PAA1RJZZKXBFG","notes":"Dont forget to prep the vegetables","start_at":"2019-03-25T03:11:00-05:00","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York"},"id":"K0YH4CV5462JB","updated_at":"2019-02-25T03:11:15-05:00","version":2}}"##
            ),
            "UpdateScheduledShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateShiftResponse.self,
                ##"{"shift":{"breaks":[{"break_type_id":"REGS1EQR1TPZ5","end_at":"2019-01-25T06:16:00-05:00","expected_duration":"PT5M","id":"X7GAQYVVRRG6P","is_paid":true,"name":"Tea Break","start_at":"2019-01-25T06:11:00-05:00"}],"created_at":"2019-02-28T00:39:02Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"employee_id":"ormj0jJJZ5OZIzxrZYJI","end_at":"2019-01-25T13:11:00-05:00","id":"K0YH4CV5462JB","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-25T03:11:00-05:00","status":"CLOSED","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York","updated_at":"2019-02-28T00:42:41Z","version":2,"wage":{"hourly_rate":{"amount":1500,"currency":"USD"},"job_id":"dZtrPh5GSDGugyXGByesVp51","tip_eligible":true,"title":"Bartender"}}}"##
            ),
            "UpdateShiftResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateSubscriptionResponse.self,
                ##"{"subscription":{"card_id":"{NEW CARD ID}","charged_through_date":"2023-03-13","created_at":"2023-01-30T19:27:32Z","customer_id":"AM69AB81FT4479YH9HGWS1HZY8","id":"7217d8ca-1fee-4446-a9e5-8540b5d8c9bb","invoice_ids":["inv:0-ChAPSfVYvNewckgf3x4iigN_ENMM","inv:0-ChBQaCCLfjcm9WEUBGxvuydJENMM"],"location_id":"LPJKHYR7WFDKN","plan_variation_id":"XOUNEKCE6NSXQW5NTSQ73MMX","source":{"name":"My Application"},"start_date":"2023-01-30","status":"ACTIVE","timezone":"UTC","version":3}}"##
            ),
            "UpdateSubscriptionResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateTeamMemberRequest.self,
                ##"{"team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["YSGH2WBKG94QZ","GA2Y9HSJ8KRYT"]},"email_address":"joe_doe@gmail.com","family_name":"Doe","given_name":"Joe","phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE","wage_setting":{"is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"job_id":"FjS8x95cqHiMenw4f1NAUH4P","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":1200,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","pay_type":"HOURLY"}]}}}"##
            ),
            "UpdateTeamMemberRequest"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateTeamMemberResponse.self,
                ##"{"team_member":{"assigned_locations":{"assignment_type":"EXPLICIT_LOCATIONS","location_ids":["GA2Y9HSJ8KRYT","YSGH2WBKG94QZ"]},"created_at":"2021-06-11T22:55:45Z","email_address":"joe_doe@example.com","family_name":"Doe","given_name":"Joe","id":"1yJlHapkseYnNPETIU1B","is_owner":false,"phone_number":"+14159283333","reference_id":"reference_id_1","status":"ACTIVE","updated_at":"2021-06-15T17:38:05Z","wage_setting":{"created_at":"2021-06-11T22:55:45Z","is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"hourly_rate":{"amount":1443,"currency":"USD"},"job_id":"FjS8x95cqHiMenw4f1NAUH4P","job_title":"Manager","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":1200,"currency":"USD"},"job_id":"VDNpRv8da51NU8qZFC5zDWpF","job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"1yJlHapkseYnNPETIU1B","updated_at":"2021-06-11T22:55:45Z","version":1}}}"##
            ),
            "UpdateTeamMemberResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateTimecardResponse.self,
                ##"{"timecard":{"breaks":[{"break_type_id":"REGS1EQR1TPZ5","end_at":"2019-01-25T06:16:00-05:00","expected_duration":"PT5M","id":"X7GAQYVVRRG6P","is_paid":true,"name":"Tea Break","start_at":"2019-01-25T06:11:00-05:00"}],"created_at":"2019-02-28T00:39:02Z","declared_cash_tip_money":{"amount":500,"currency":"USD"},"end_at":"2019-01-25T13:11:00-05:00","id":"K0YH4CV5462JB","location_id":"PAA1RJZZKXBFG","start_at":"2019-01-25T03:11:00-05:00","status":"CLOSED","team_member_id":"ormj0jJJZ5OZIzxrZYJI","timezone":"America/New_York","updated_at":"2019-02-28T00:42:41Z","version":2,"wage":{"hourly_rate":{"amount":1500,"currency":"USD"},"job_id":"dZtrPh5GSDGugyXGByesVp51","tip_eligible":true,"title":"Bartender"}}}"##
            ),
            "UpdateTimecardResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateTransferOrderResponse.self,
                ##"{"transfer_order":{"created_at":"2025-01-15T10:30:00Z","created_by_team_member_id":"EXAMPLE_TEAM_MEMBER_ID_789","destination_location_id":"EXAMPLE_DEST_LOCATION_ID_101","expected_at":"2025-11-10T08:00:00Z","id":"EXAMPLE_TRANSFER_ORDER_ID_123","line_items":[{"item_variation_id":"EXAMPLE_ITEM_VARIATION_ID_001","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"7","quantity_pending":"7","quantity_received":"0","uid":"1"},{"item_variation_id":"EXAMPLE_NEW_ITEM_VARIATION_ID_003","quantity_canceled":"0","quantity_damaged":"0","quantity_ordered":"2","quantity_pending":"2","quantity_received":"0","uid":"3"}],"notes":"Updated: Priority transfer due to low stock at destination","source_location_id":"EXAMPLE_SOURCE_LOCATION_ID_789","status":"DRAFT","tracking_number":"TRACK987654321","updated_at":"2025-01-15T11:15:00Z","version":1753122900456}}"##
            ),
            "UpdateTransferOrderResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateVendorRequest.self,
                ##"{"idempotency_key":"8fc6a5b0-9fe8-4b46-b46b-2ef95793abbe","vendor":{"id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Jack's Chicken Shack","status":"ACTIVE","version":1}}"##
            ),
            "UpdateVendorRequest"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateVendorResponse.self,
                ##"{"vendor":{"account_number":"4025391","address":{"address_line_1":"505 Electric Ave","address_line_2":"Suite 600","administrative_district_level_1":"NY","country":"US","locality":"New York","postal_code":"10003"},"contacts":[{"email_address":"joe@joesfreshseafood.com","id":"INV_VC_FMCYHBWT1TPL8MFH52PBMEN92A","name":"Joe Burrow","ordinal":0,"phone_number":"1-212-555-4250"}],"created_at":"2022-03-16T10:21:54.859Z","id":"INV_V_JDKYHBWT1D4F8MFH63DBMEN8Y4","name":"Jack's Chicken Shack","status":"ACTIVE","updated_at":"2022-03-16T20:21:54.859Z","version":2}}"##
            ),
            "UpdateVendorResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateWageSettingResponse.self,
                ##"{"wage_setting":{"created_at":"2019-07-10T17:26:48+00:00","is_overtime_exempt":true,"job_assignments":[{"annual_rate":{"amount":3000000,"currency":"USD"},"hourly_rate":{"amount":1443,"currency":"USD"},"job_title":"Manager","pay_type":"SALARY","weekly_hours":40},{"hourly_rate":{"amount":2000,"currency":"USD"},"job_title":"Cashier","pay_type":"HOURLY"}],"team_member_id":"-3oZQKPKVk6gUXU_V5Qa","updated_at":"2020-06-11T23:12:04+00:00","version":1}}"##
            ),
            "UpdateWageSettingResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpdateWebhookSubscriptionResponse.self,
                ##"{"subscription":{"api_version":"2021-12-15","created_at":"2022-01-10 23:29:48 +0000 UTC","enabled":false,"event_types":["payment.created","payment.updated"],"id":"wbhk_b35f6b3145074cf9ad513610786c19d5","name":"Updated Example Webhook Subscription","notification_url":"https://example-webhook-url.com","updated_at":"2022-01-10 23:45:51 +0000 UTC"}}"##
            ),
            "UpdateWebhookSubscriptionResponse"
        )
        #expect(try Self.roundTrips(Square.UpdateWebhookSubscriptionSignatureKeyResponse.self, ##"{"signature_key":"1k9bIJKCeTmSQwyagtNRLg"}"##), "UpdateWebhookSubscriptionSignatureKeyResponse")
        #expect(
            try Self.roundTrips(
                Square.UpdateWorkweekConfigResponse.self,
                ##"{"workweek_config":{"created_at":"2016-02-04T00:58:24Z","id":"FY4VCAQN700GM","start_of_day_local_time":"10:00","start_of_week":"MON","updated_at":"2019-02-28T01:04:35Z","version":11}}"##
            ),
            "UpdateWorkweekConfigResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertBookingCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2022-11-16T15:50:27Z","key":"favoriteShampoo","updated_at":"2022-11-16T15:50:27Z","value":"Spring Fresh","version":1,"visibility":"VISIBILITY_READ_ONLY"},"errors":[]}"##
            ),
            "UpsertBookingCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertCatalogObjectResponse.self,
                ##"{"catalog_object":{"id":"R2TA2FOBUGCJZNIWJSOSNAI4","is_deleted":false,"item_data":{"abbreviation":"Ch","description":"Hot Chocolate","description_html":"<p><strong>Hot</strong> Chocolate</p>","description_plaintext":"Hot Chocolate","name":"Cocoa","product_type":"REGULAR","variations":[{"id":"QRT53UP4LITLWGOGBZCUWP63","is_deleted":false,"item_variation_data":{"item_id":"R2TA2FOBUGCJZNIWJSOSNAI4","name":"Small","ordinal":0,"pricing_type":"VARIABLE_PRICING","stockable":true},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2021-06-14T15:51:39.021Z","version":1623685899021},{"id":"NS77DKEIQ3AEQTCP727DSA7U","is_deleted":false,"item_variation_data":{"item_id":"R2TA2FOBUGCJZNIWJSOSNAI4","name":"Large","ordinal":1,"price_money":{"amount":400,"currency":"USD"},"pricing_type":"FIXED_PRICING","stockable":true},"present_at_all_locations":true,"type":"ITEM_VARIATION","updated_at":"2021-06-14T15:51:39.021Z","version":1623685899021}]},"present_at_all_locations":true,"type":"ITEM","updated_at":"2021-06-14T15:51:39.021Z","version":1623685899021},"id_mappings":[{"client_object_id":"#Cocoa","object_id":"R2TA2FOBUGCJZNIWJSOSNAI4"},{"client_object_id":"#Small","object_id":"QRT53UP4LITLWGOGBZCUWP63"},{"client_object_id":"#Large","object_id":"NS77DKEIQ3AEQTCP727DSA7U"}]}"##
            ),
            "UpsertCatalogObjectResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertCustomerCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2022-04-26T15:50:27Z","key":"favoritemovie","updated_at":"2022-04-26T15:50:27Z","value":"Dune","version":1,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "UpsertCustomerCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertLocationCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2023-01-09T19:02:58.647Z","key":"bestseller","updated_at":"2023-01-09T19:21:04.551Z","value":"hot cocoa","version":2,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "UpsertLocationCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertMerchantCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2023-05-06T19:02:58.647Z","key":"alternative_seller_name","updated_at":"2023-05-06T19:21:04.551Z","value":"Ultimate Sneaker Store","version":2,"visibility":"VISIBILITY_READ_ONLY"}}"##
            ),
            "UpsertMerchantCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertOrderCustomAttributeResponse.self,
                ##"{"custom_attribute":{"created_at":"2022-10-06T20:41:22.673Z","key":"table-number","updated_at":"2022-10-06T20:41:22.673Z","value":"42","version":1,"visibility":"VISIBILITY_READ_WRITE_VALUES"}}"##
            ),
            "UpsertOrderCustomAttributeResponse"
        )
        #expect(
            try Self.roundTrips(
                Square.UpsertSnippetResponse.self,
                ##"{"snippet":{"content":"<script>var js = 1;</script>","created_at":"2021-03-11T25:40:09.000000Z","id":"snippet_5d178150-a6c0-11eb-a9f1-437e6a2881e7","site_id":"site_278075276488921835","updated_at":"2021-03-11T25:40:09.000000Z"}}"##
            ),
            "UpsertSnippetResponse"
        )
    }
}

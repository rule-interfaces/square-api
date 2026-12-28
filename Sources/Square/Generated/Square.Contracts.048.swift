public import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Customers: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path {
    public var customers: Square.Path.Customers { .init(contract: contract) }
}

extension Square.Path.Customers {
    public func list(
        cursor: String? = nil,
        limit: Int64? = nil,
        sortField: SquareContracts1.Customers.Request.ListQuery.SortField? = nil,
        sortOrder: SquareContracts1.Customers.Request.ListQuery.SortOrder? = nil,
        count: Bool? = nil
    ) async throws(Square.Failure) -> Square.ListCustomersResponse {
        try await self.contract.customers.list(SquareContracts1.Customers.Request.ListQuery(cursor: cursor, limit: limit, sortField: sortField, sortOrder: sortOrder, count: count))
    }

    public func create(
        idempotencyKey: String? = nil,
        givenName: String? = nil,
        familyName: String? = nil,
        companyName: String? = nil,
        nickname: String? = nil,
        emailAddress: String? = nil,
        address: Square.Address? = nil,
        phoneNumber: String? = nil,
        referenceId: String? = nil,
        note: String? = nil,
        birthday: String? = nil,
        taxIds: Square.CustomerTaxIds? = nil
    ) async throws(Square.Failure) -> Square.CreateCustomerResponse {
        try await self.contract.customers.create(
            SquareContracts1.Customers.Request.Create(
                idempotencyKey: idempotencyKey,
                givenName: givenName,
                familyName: familyName,
                companyName: companyName,
                nickname: nickname,
                emailAddress: emailAddress,
                address: address,
                phoneNumber: phoneNumber,
                referenceId: referenceId,
                note: note,
                birthday: birthday,
                taxIds: taxIds
            )
        )
    }
}

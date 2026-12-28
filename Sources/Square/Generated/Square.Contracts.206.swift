import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path {
    public struct Customer: Sendable {
        package let contract: SquareContracts.API
        package let customerId: String
    }
}

extension Square.Path {
    public func customer(_ customerId: String) -> Square.Path.Customer { .init(contract: contract, customerId: customerId) }
}

extension Square.Path.Customer {
    public func get() async throws(Square.Failure) -> Square.RetrieveCustomerResponse { try await self.contract.customers.get(customerId: self.customerId) }

    public func update(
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
        version: Int64? = nil,
        taxIds: Square.CustomerTaxIds? = nil
    ) async throws(Square.Failure) -> Square.UpdateCustomerResponse {
        try await self.contract.customers.update(
            customerId: self.customerId,
            SquareContracts1.Customers.Request.Update(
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
                version: version,
                taxIds: taxIds
            )
        )
    }

    public func delete(version: Int64? = nil) async throws(Square.Failure) -> Square.DeleteCustomerResponse {
        try await self.contract.customers.delete(customerId: self.customerId, SquareContracts1.Customers.Request.DeleteQuery(version: version))
    }
}

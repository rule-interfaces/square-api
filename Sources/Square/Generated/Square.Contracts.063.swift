public import Square_Contracts_1
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension Square.Path.Devices {
    public struct Codes: Sendable {
        package let contract: SquareContracts.API
    }
}

extension Square.Path.Devices {
    public var codes: Square.Path.Devices.Codes { .init(contract: contract) }
}

extension Square.Path.Devices.Codes {
    public func list(
        cursor: String? = nil,
        locationId: String? = nil,
        productType: String? = nil,
        status: SquareContracts1.Devices.Codes.Request.ListQuery.Status? = nil
    ) async throws(Square.Failure) -> Square.ListDeviceCodesResponse {
        try await self.contract.devices.codes.list(SquareContracts1.Devices.Codes.Request.ListQuery(cursor: cursor, locationId: locationId, productType: productType, status: status))
    }

    public func create(idempotencyKey: String, deviceCode: Square.DeviceCode) async throws(Square.Failure) -> Square.CreateDeviceCodeResponse {
        try await self.contract.devices.codes.create(SquareContracts1.Devices.Codes.Request.Create(idempotencyKey: idempotencyKey, deviceCode: deviceCode))
    }
}

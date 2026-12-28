import Square_Contracts_1
public import Square_Types
public import Square_Types_1

extension Square.Path.Devices {
    public struct Code: Sendable {
        package let contract: SquareContracts.API
        package let id: String
    }
}

extension Square.Path.Devices {
    public func code(_ id: String) -> Square.Path.Devices.Code { .init(contract: contract, id: id) }
}

extension Square.Path.Devices.Code {
    public func get() async throws(Square.Failure) -> Square.GetDeviceCodeResponse { try await self.contract.devices.codes.get(id: self.id) }
}

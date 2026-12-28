import Square_Contracts_1
public import Square_Types
public import Square_Types_2

extension Square.Path {
    public struct Device: Sendable {
        package let contract: SquareContracts.API
        package let deviceId: String
    }
}

extension Square.Path {
    public func device(_ deviceId: String) -> Square.Path.Device { .init(contract: contract, deviceId: deviceId) }
}

extension Square.Path.Device {
    public func get() async throws(Square.Failure) -> Square.GetDeviceResponse { try await self.contract.devices.get(deviceId: self.deviceId) }
}

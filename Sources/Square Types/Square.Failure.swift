public import IETF_RFC_9110
public import Square_Types_1

extension Square {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, errors: [Square.Error])
        case unreachable
        case unreadable
    }
}

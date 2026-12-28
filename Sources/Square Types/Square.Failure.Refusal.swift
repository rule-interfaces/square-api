import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Square_Types_1

extension Square.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Square.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Square.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Square.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Square.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Square.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, errors: explanation?.errors ?? [])
    }

    public func serialize(_ output: Square.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let errors) = output else { throw .unprintable }
        buffer.status = status
        guard !errors.isEmpty else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Square.Failure.Explanation.coder.serialize(Square.Failure.Explanation(errors: errors), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Square.Failure.Refusal: Swift.Equatable {}
extension Square.Failure.Refusal: Swift.Hashable {}

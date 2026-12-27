import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Weaviate.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Weaviate.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Weaviate.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Weaviate.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Weaviate.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Weaviate.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code, reason: explanation?.reason)
    }

    public func serialize(_ output: Weaviate.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Weaviate.Failure.Explanation.coder.serialize(Weaviate.Failure.Explanation(error: reason.map { [.init(message: $0)] }, code: code), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Weaviate.Failure.Refusal: Swift.Equatable {}
extension Weaviate.Failure.Refusal: Swift.Hashable {}

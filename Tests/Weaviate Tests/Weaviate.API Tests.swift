import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import Weaviate
import Weaviate_Test_Support

@Suite struct `Weaviate.API Tests` {}

extension `Weaviate.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Weaviate.Path {
        Weaviate.Path(
            Weaviate.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static func refusal(_ body: Swift.String) async -> Weaviate.Failure? {
        do throws(Weaviate.Failure) {
            try await answering(.notFound, body).schema("Article").tenants.delete(["tenantA"])
            return nil
        } catch {
            return error
        }
    }

    @Test
    func `the description's example of a batch reference is read and written back`() throws {
        let example = #"{"from":"weaviate://localhost/Zoo/a5d09582-4239-4702-81c9-92a6e0122bb4/hasAnimals","to":"weaviate://localhost/97525810-a9a5-4eb0-858a-71449aeb007f"}"#
        let reference = try Weaviate.BatchReference.coder.parse(json: Self.json(example))
        var written: [UInt8] = []
        try Weaviate.BatchReference.coder.serialize(reference, into: &written)

        #expect(try Self.members(Self.json(Swift::String(decoding: written, as: UTF8.self))) == Self.members(Self.json(example)))
    }

    @Test
    func `the description's example of a where filter is read and written back`() throws {
        let example = #"{"operator":"GreaterThanEqual","path":["inCity","city","name"],"valueInt":2000}"#
        let filter = try Weaviate.WhereFilter.coder.parse(json: Self.json(example))
        var written: [UInt8] = []
        try Weaviate.WhereFilter.coder.serialize(filter, into: &written)

        #expect(filter.path == ["inCity", "city", "name"])
        #expect(try Self.members(Self.json(Swift::String(decoding: written, as: UTF8.self))) == Self.members(Self.json(example)))
    }

    @Test
    func `every call stands below v1`() throws {
        #expect(try Weaviate.API.router.request(for: .get(.init())).target.reference == "/v1")
        #expect(try Weaviate.API.router.request(for: .schema(.getHeaders(.init(.init())))).target.reference == "/v1/schema")
    }

    @Test
    func `a refusal holds the vendor's code and words, in either shape`() async {
        #expect(await Self.refusal(#"{"error":[{"message":"a"},{"message":"b"}]}"#) == .refused(.notFound, code: nil, reason: "a\nb"))
        #expect(await Self.refusal(#"{"errorCode":"X","message":"no"}"#) == .refused(.notFound, code: "X", reason: "no"))
        #expect(await Self.refusal("") == .refused(.notFound, code: nil, reason: nil))
    }

    @Test
    func `a refusal written by a server is read back`() throws {
        let failure = Weaviate.Failure.refused(.notFound, code: "X", reason: "no")
        var response = HTTP.Router.Response(status: .ok)
        try Weaviate.Failure.refusal.serialize(failure, into: &response)
        var read = response

        #expect(Self.text(response.content) == #"{"error":[{"message":"no"}],"errorCode":"X"}"#)
        #expect(try Weaviate.Failure.refusal.parse(&read) == failure)
    }
}

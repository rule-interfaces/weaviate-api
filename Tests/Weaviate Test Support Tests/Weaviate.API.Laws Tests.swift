import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing
import Weaviate
import Weaviate_Test_Support

@Suite struct `Weaviate.API.Laws Tests` {}

extension `Weaviate.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Weaviate.API.Call = .schema(.delete(.init(className: "Article")))
        let api = Weaviate.API(sending: { request in
            guard request.target.reference == "/v1/schema/Article" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: [])
        })

        #expect(try Weaviate.API.router.request(for: call).target.reference == "/v1/schema/Article")
        #expect(try Weaviate.API.Laws.reads(call))
        try await Weaviate.Path(api).schema("Article").delete()
    }
}

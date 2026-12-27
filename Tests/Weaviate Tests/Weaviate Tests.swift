#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Weaviate
    import Weaviate_HTTP_Client

    @Suite struct `Weaviate Tests` {}

    extension `Weaviate Tests` {
        private static func sent(key: Weaviate.Key?) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [])
            }
            let origin = try IETF.RFC.`3986`.URI("http://localhost:8080")
            let client = try Weaviate.client(at: origin, key: key, over: network)
            try await Weaviate.Path(Weaviate.API(over: client)).schema("Article").tenants.delete(["tenantA"])
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the server, with the key`() async throws {
            let request = try await Self.sent(key: "key")

            #expect(request.method == .delete)
            #expect(request.target.reference == "http://localhost:8080/v1/schema/Article/tenants")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"["tenantA"]"#)
        }

        @Test
        func `without a key no authorization is sent`() async throws {
            let request = try await Self.sent(key: nil)

            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif

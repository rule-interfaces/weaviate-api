#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import Weaviate
    import Weaviate_HTTP_Client

    extension Allocations {
        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "http://localhost:8080")
            let key: Weaviate.Key = "key"
            Self.record("Weaviate.client(at:key:over:)", expected: 14) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Weaviate.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Weaviate_Types

    extension Allocations {
        @Test
        func `Mirror of a credential`() {
            let credential = Weaviate.DBUserCredential(userId: "user", secureHash: "hash")
            Self.record("Weaviate.DBUserCredential.customMirror", expected: 6) {
                Benchmark.consume(credential.customMirror)
            }
        }

    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Weaviate_Types

    extension Allocations {
        @Test
        func `Mirror of a credential`() {
            let credential = Weaviate.DBUserCredential(secureHash: "hash")
            Self.record("Weaviate.DBUserCredential.customMirror", expected: 6) {
                Benchmark.consume(credential.customMirror)
            }
        }

        @Test
        func `Shape of joined fields`() {
            let fields = Weaviate.Joined<Swift::String>.fields
            Self.record("Weaviate.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(fields.shape)
            }
        }
    }
#endif

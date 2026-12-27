#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Weaviate

    extension Allocations {
        @Test
        func `Shape of joined fields`() {
            let fields = Weaviate.Joined<Swift::String>.fields
            Self.record("Weaviate.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(fields.shape)
            }
        }
    }
#endif

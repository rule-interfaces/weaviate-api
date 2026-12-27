#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import IETF_RFC_9562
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


        @Test
        func `Reply to an applied scaling plan`() {
            let id = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: "14c1560e-2749-4522-bb62-d1458451830a")
            let operations = [id]
            Self.record("Weaviate.ReplicationScaleApplyResponse.init(operationIds:planId:collection:)", expected: 0) {
                Benchmark.consume(Weaviate.ReplicationScaleApplyResponse(operationIds: operations, planId: id, collection: "Article"))
            }
        }
    }
#endif

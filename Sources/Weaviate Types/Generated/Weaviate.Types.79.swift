public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BM25Config: Hashable, Sendable, JSON.Coded {
        public var k1: Double?
        public var b: Double?

        public init(k1: Double? = nil, b: Double? = nil) {
            self.k1 = k1
            self.b = b
        }
    }
}

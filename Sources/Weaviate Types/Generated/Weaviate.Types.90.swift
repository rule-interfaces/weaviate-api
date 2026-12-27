import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeStats: Hashable, Sendable, JSON.Coded {
        @Named("shardCount")
        public var shardCount: Double?
        @Named("objectCount")
        public var objectCount: Double?

        public init(shardCount: Double? = nil, objectCount: Double? = nil) {
            self.shardCount = shardCount
            self.objectCount = objectCount
        }
    }
}

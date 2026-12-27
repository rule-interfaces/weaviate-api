public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationShardingState: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var shards: [Weaviate.ReplicationShardReplicas]?

        public init(collection: String? = nil, shards: [Weaviate.ReplicationShardReplicas]? = nil) {
            self.collection = collection
            self.shards = shards
        }
    }
}

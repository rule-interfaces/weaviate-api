public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationShardReplicas: Hashable, Sendable, JSON.Coded {
        public var shard: String?
        public var replicas: [String]?

        public init(shard: String? = nil, replicas: [String]? = nil) {
            self.shard = shard
            self.replicas = replicas
        }
    }
}

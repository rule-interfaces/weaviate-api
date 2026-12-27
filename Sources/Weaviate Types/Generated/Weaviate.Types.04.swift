import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationShardingStateResponse: Hashable, Sendable, JSON.Coded {
        @Named("shardingState")
        public var shardingState: Weaviate.ReplicationShardingState?

        public init(shardingState: Weaviate.ReplicationShardingState? = nil) {
            self.shardingState = shardingState
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeShardStatus: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var `class`: String?
        @Named("objectCount")
        public var objectCount: Double?
        @Named("vectorIndexingStatus")
        public var vectorIndexingStatus: String?
        public var compressed: Bool?
        @Named("vectorQueueLength")
        public var vectorQueueLength: Double?
        public var loaded: Bool?
        @Named("asyncReplicationStatus")
        public var asyncReplicationStatus: [Weaviate.AsyncReplicationStatus]?
        @Named("numberOfReplicas")
        public var numberOfReplicas: Int64?
        @Named("replicationFactor")
        public var replicationFactor: Int64?

        public init(
            name: String? = nil,
            class: String? = nil,
            objectCount: Double? = nil,
            vectorIndexingStatus: String? = nil,
            compressed: Bool? = nil,
            vectorQueueLength: Double? = nil,
            loaded: Bool? = nil,
            asyncReplicationStatus: [Weaviate.AsyncReplicationStatus]? = nil,
            numberOfReplicas: Int64? = nil,
            replicationFactor: Int64? = nil
        ) {
            self.name = name
            self.`class` = `class`
            self.objectCount = objectCount
            self.vectorIndexingStatus = vectorIndexingStatus
            self.compressed = compressed
            self.vectorQueueLength = vectorQueueLength
            self.loaded = loaded
            self.asyncReplicationStatus = asyncReplicationStatus
            self.numberOfReplicas = numberOfReplicas
            self.replicationFactor = replicationFactor
        }
    }
}

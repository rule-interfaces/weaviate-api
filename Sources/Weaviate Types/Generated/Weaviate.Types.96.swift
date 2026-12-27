import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncReplicationStatus: Hashable, Sendable, JSON.Coded {
        @Named("objectsPropagated")
        public var objectsPropagated: Double?
        @Named("startDiffTimeUnixMillis")
        public var startDiffTimeUnixMillis: Double?
        @Named("targetNode")
        public var targetNode: String?

        public init(objectsPropagated: Double? = nil, startDiffTimeUnixMillis: Double? = nil, targetNode: String? = nil) {
            self.objectsPropagated = objectsPropagated
            self.startDiffTimeUnixMillis = startDiffTimeUnixMillis
            self.targetNode = targetNode
        }
    }
}

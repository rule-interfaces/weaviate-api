public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesStatusResponse: Hashable, Sendable, JSON.Coded {
        public var nodes: [Weaviate.NodeStatus]?

        public init(nodes: [Weaviate.NodeStatus]? = nil) {
            self.nodes = nodes
        }
    }
}

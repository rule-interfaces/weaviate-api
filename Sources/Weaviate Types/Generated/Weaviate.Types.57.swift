public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatisticsResponse: Hashable, Sendable, JSON.Coded {
        public var statistics: [Weaviate.Statistics]?
        public var synchronized: Bool?

        public init(statistics: [Weaviate.Statistics]? = nil, synchronized: Bool? = nil) {
            self.statistics = statistics
            self.synchronized = synchronized
        }
    }
}

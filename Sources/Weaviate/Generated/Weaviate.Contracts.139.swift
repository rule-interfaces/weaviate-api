public import Weaviate_Types

extension Weaviate.Path.Cluster {
    public struct Statistics: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Cluster {
    public var statistics: Weaviate.Path.Cluster.Statistics { .init(contract: contract) }
}

extension Weaviate.Path.Cluster.Statistics {
    public func get() async throws(Weaviate.Failure) -> Weaviate.ClusterStatisticsResponse { try await self.contract.cluster.statistics.get() }
}

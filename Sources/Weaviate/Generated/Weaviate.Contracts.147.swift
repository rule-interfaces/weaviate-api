public import JSON
public import Weaviate_Types

extension Weaviate.Path.Aggregate {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let collection: String
    }
}

extension Weaviate.Path.Aggregate {
    public func callAsFunction(_ collection: String) -> Weaviate.Path.Aggregate.Item { .init(contract: contract, collection: collection) }
}

extension Weaviate.Path.Aggregate.Item {
    public func run(
        groupBy: String? = nil,
        returnMetrics: [String]? = nil,
        where: Weaviate.WhereFilter? = nil,
        limit: Int64? = nil,
        tenant: String? = nil,
        over: JSON? = nil,
        objectLimit: Int64? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.AggregateResponse {
        try await self.contract.aggregate.run(
            collection: self.collection,
            WeaviateContracts.API.Aggregate.Request.Run(groupBy: groupBy, returnMetrics: returnMetrics, where: `where`, limit: limit, tenant: tenant, over: over, objectLimit: objectLimit)
        )
    }
}

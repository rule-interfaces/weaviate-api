public import Weaviate_Types

extension Weaviate.Path.Batch {
    public struct References: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Batch {
    public var references: Weaviate.Path.Batch.References { .init(contract: contract) }
}

extension Weaviate.Path.Batch.References {
    public func create(_ query: WeaviateContracts.API.Batch.References.Request.CreateQuery, _ request: [Weaviate.BatchReference]) async throws(Weaviate.Failure) -> [Weaviate.BatchReferenceResponse] {
        try await self.contract.batch.references.create(query, request)
    }
}

public import Weaviate_Types

extension Weaviate.Path.Batch {
    public struct Objects: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Batch {
    public var objects: Weaviate.Path.Batch.Objects { .init(contract: contract) }
}

extension Weaviate.Path.Batch.Objects {
    public func create(
        _ query: WeaviateContracts.API.Batch.Objects.Request.CreateQuery,
        _ request: WeaviateContracts.API.Batch.Objects.Request.Create
    ) async throws(Weaviate.Failure) -> [Weaviate.ObjectsGetResponse] {
        try await self.contract.batch.objects.create(query, request)
    }

    public func delete(
        _ query: WeaviateContracts.API.Batch.Objects.Request.DeleteQuery,
        _ request: WeaviateContracts.API.Batch.Objects.Request.Delete
    ) async throws(Weaviate.Failure) -> Weaviate.BatchDeleteResponse {
        try await self.contract.batch.objects.delete(query, request)
    }
}

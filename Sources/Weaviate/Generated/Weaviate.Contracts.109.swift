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
        consistencyLevel: String? = nil,
        fields: [WeaviateContracts.API.Batch.Objects.Request.Create.Fields]? = nil,
        objects: [Weaviate.Object]? = nil
    ) async throws(Weaviate.Failure) -> [Weaviate.ObjectsGetResponse] {
        try await self.contract.batch.objects.create(
            WeaviateContracts.API.Batch.Objects.Request.CreateQuery(consistencyLevel: consistencyLevel),
            WeaviateContracts.API.Batch.Objects.Request.Create(fields: fields, objects: objects)
        )
    }

    public func delete(
        consistencyLevel: String? = nil,
        tenant: String? = nil,
        match: WeaviateContracts.API.Batch.Objects.Request.Delete.Match? = nil,
        output: String? = nil,
        deletionTimeUnixMilli: Int64? = nil,
        dryRun: Bool? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.BatchDeleteResponse {
        try await self.contract.batch.objects.delete(
            WeaviateContracts.API.Batch.Objects.Request.DeleteQuery(consistencyLevel: consistencyLevel, tenant: tenant),
            WeaviateContracts.API.Batch.Objects.Request.Delete(match: match, output: output, deletionTimeUnixMilli: deletionTimeUnixMilli, dryRun: dryRun)
        )
    }
}

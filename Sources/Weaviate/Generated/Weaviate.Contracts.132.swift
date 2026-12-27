public import Weaviate_Types

extension Weaviate.Path.Backups {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let backend: String
        package let id: String
    }
}

extension Weaviate.Path.Backups {
    public func callAsFunction(_ backend: String, _ id: String) -> Weaviate.Path.Backups.Item { .init(contract: contract, backend: backend, id: id) }
}

extension Weaviate.Path.Backups.Item {
    public func get(bucket: String? = nil, path: String? = nil) async throws(Weaviate.Failure) -> Weaviate.BackupCreateStatusResponse {
        try await self.contract.backups.get(backend: self.backend, id: self.id, WeaviateContracts.API.Backups.Request.GetQuery(bucket: bucket, path: path))
    }

    public func cancel(bucket: String? = nil, path: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.backups.cancel(backend: self.backend, id: self.id, WeaviateContracts.API.Backups.Request.CancelQuery(bucket: bucket, path: path))
    }
}
